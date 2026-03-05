<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Product;
use App\Models\Transaction;
use App\Models\CartTracking;
use App\Models\CustomerFeedback;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Str;

class OrderController extends Controller
{
    /**
     * Get user's orders (Customer)
     */
    public function myOrders(Request $request)
    {
        $user = $request->user();
        
        $orders = Order::where('user_id', $user->id)
            ->with(['items', 'transaction'])
            ->orderBy('created_at', 'desc')
            ->paginate($request->get('per_page', 15));

        return $this->successResponse($orders);
    }

    /**
     * Get vendor's orders (Vendor)
     */
    public function vendorOrders(Request $request)
    {
        $user = $request->user();
        
        // Get vendor's product IDs
        $productIds = Product::where('vendor_id', $user->id)->pluck('id');
        
        // Get orders containing vendor's products
        $orders = Order::whereHas('items', function ($query) use ($productIds) {
            $query->whereIn('product_id', $productIds);
        })
        ->with(['items' => function ($query) use ($productIds) {
            $query->whereIn('product_id', $productIds);
        }, 'user'])
        ->orderBy('created_at', 'desc')
        ->paginate($request->get('per_page', 15));

        // Calculate vendor-specific totals
        foreach ($orders as $order) {
            $vendorItems = $order->items->whereIn('product_id', $productIds);
            $order->vendor_subtotal = $vendorItems->sum(function ($item) {
                return $item->price * $item->quantity;
            });
            $order->vendor_items_count = $vendorItems->count();
        }

        return $this->successResponse($orders);
    }

    /**
     * Get all orders (Admin)
     */
    public function index(Request $request)
    {
        $this->authorize('view orders');

        $query = Order::with(['user', 'items', 'transaction']);

        // Apply filters
        if ($request->has('status')) {
            $query->where('status', $request->status);
        }

        if ($request->has('date_from')) {
            $query->whereDate('created_at', '>=', $request->date_from);
        }

        if ($request->has('date_to')) {
            $query->whereDate('created_at', '<=', $request->date_to);
        }

        if ($request->has('customer_email')) {
            $query->where('customer_email', 'like', '%' . $request->customer_email . '%');
        }

        if ($request->has('order_id')) {
            $query->where('external_id', 'like', '%' . $request->order_id . '%');
        }

        // Sorting
        $sortBy = $request->get('sort_by', 'created_at');
        $sortOrder = $request->get('sort_order', 'desc');
        $query->orderBy($sortBy, $sortOrder);

        $orders = $query->paginate($request->get('per_page', 15));

        // Add statistics
        $statistics = [
            'total_orders' => Order::count(),
            'pending_orders' => Order::where('status', Order::STATUS_PENDING)->count(),
            'processing_orders' => Order::where('status', Order::STATUS_PROCESSING)->count(),
            'completed_orders' => Order::where('status', Order::STATUS_COMPLETED)->count(),
            'cancelled_orders' => Order::where('status', Order::STATUS_CANCELLED)->count(),
            'total_revenue' => Order::where('status', Order::STATUS_COMPLETED)->sum('total_cost'),
            'average_order_value' => Order::where('status', Order::STATUS_COMPLETED)->avg('total_cost'),
        ];

        return $this->successResponse([
            'orders' => $orders,
            'statistics' => $statistics,
        ]);
    }

    /**
     * Get single order
     */
    public function show(Request $request, $id)
    {
        $order = Order::with(['items', 'user', 'transaction'])->findOrFail($id);

        // Check authorization
        $user = $request->user();
        if ($user->hasRole('user') && $order->user_id !== $user->id) {
            return $this->errorResponse('Unauthorized', 403);
        }

        if ($user->hasRole('vendor')) {
            $vendorProductIds = Product::where('vendor_id', $user->id)->pluck('id');
            $hasVendorItems = $order->items()->whereIn('product_id', $vendorProductIds)->exists();
            
            if (!$hasVendorItems) {
                return $this->errorResponse('Unauthorized', 403);
            }

            // Filter items for vendor
            $order->setRelation('items', $order->items->whereIn('product_id', $vendorProductIds));
        }

        return $this->successResponse($order);
    }

    /**
     * Track order by external ID (for guest checkout)
     */
    public function trackOrder(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'order_id' => 'required|string',
            'email' => 'required|email',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $order = Order::where('external_id', $request->order_id)
            ->where('customer_email', $request->email)
            ->with('items')
            ->first();

        if (!$order) {
            return $this->errorResponse('Order not found', 404);
        }

        return $this->successResponse($order);
    }

    /**
     * Update order status (Admin/Vendor)
     */
    public function updateStatus(Request $request, $id)
    {
        $order = Order::findOrFail($id);
        $user = $request->user();

        // Check authorization
        if ($user->hasRole('vendor')) {
            $vendorProductIds = Product::where('vendor_id', $user->id)->pluck('id');
            $hasVendorItems = $order->items()->whereIn('product_id', $vendorProductIds)->exists();
            
            if (!$hasVendorItems) {
                return $this->errorResponse('Unauthorized', 403);
            }
        }

        $validator = Validator::make($request->all(), [
            'status' => 'required|in:' . implode(',', [
                Order::STATUS_PENDING,
                Order::STATUS_PROCESSING,
                Order::STATUS_COMPLETED,
                Order::STATUS_CANCELLED,
                Order::STATUS_REFUNDED,
            ]),
            'notes' => 'sometimes|string',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $oldStatus = $order->status;
        $order->status = $request->status;
        
        if ($request->has('notes')) {
            $order->notes = $request->notes;
        }

        $order->save();

        // Handle stock for cancelled orders
        if ($request->status === Order::STATUS_CANCELLED && $oldStatus !== Order::STATUS_CANCELLED) {
            foreach ($order->items as $item) {
                $product = Product::find($item->product_id);
                if ($product && $product->manage_stock) {
                    $product->increment('stock_quantity', $item->quantity);
                }
            }
        }

        // Send email notification
        // Mail::to($order->customer_email)->send(new OrderStatusUpdated($order));

        return $this->successResponse($order, 'Order status updated successfully');
    }

    /**
     * Cancel order (Customer/Admin)
     */
    public function cancel(Request $request, $id)
    {
        $order = Order::findOrFail($id);
        $user = $request->user();

        // Check if user can cancel
        if ($user->hasRole('user') && $order->user_id !== $user->id) {
            return $this->errorResponse('Unauthorized', 403);
        }

        if (!in_array($order->status, [Order::STATUS_PENDING, Order::STATUS_PROCESSING])) {
            return $this->errorResponse('Order cannot be cancelled in its current status', 400);
        }

        $order->status = Order::STATUS_CANCELLED;
        $order->save();

        // Restore stock
        foreach ($order->items as $item) {
            $product = Product::find($item->product_id);
            if ($product && $product->manage_stock) {
                $product->increment('stock_quantity', $item->quantity);
            }
        }

        // Process refund if payment was made
        if ($order->transaction && $order->transaction->status === 'completed') {
            // Process refund through Stripe
            // $this->processRefund($order);
        }

        return $this->successResponse($order, 'Order cancelled successfully');
    }

    /**
     * Get order invoice
     */
    public function getInvoice(Request $request, $id)
    {
        $order = Order::with('items')->findOrFail($id);
        $user = $request->user();

        // Check authorization
        if ($user->hasRole('user') && $order->user_id !== $user->id) {
            return $this->errorResponse('Unauthorized', 403);
        }

        // Generate PDF invoice
        // $pdf = PDF::loadView('invoices.order', compact('order'));
        
        // return $pdf->download('invoice-' . $order->external_id . '.pdf');

        return $this->successResponse([
            'invoice_url' => url('/api/v1/orders/' . $order->id . '/download'),
            'order' => $order,
        ]);
    }

    /**
     * Add review to order item
     */
    public function addReview(Request $request, $id, $itemId)
    {
        $order = Order::findOrFail($id);
        $user = $request->user();

        // Check if user owns the order
        if ($order->user_id !== $user->id) {
            return $this->errorResponse('Unauthorized', 403);
        }

        // Check if order is completed
        if ($order->status !== Order::STATUS_COMPLETED) {
            return $this->errorResponse('Can only review completed orders', 400);
        }

        $orderItem = $order->items()->findOrFail($itemId);

        $validator = Validator::make($request->all(), [
            'rating' => 'required|integer|min:1|max:5',
            'review_title' => 'sometimes|string|max:255',
            'review_text' => 'sometimes|string',
            'pros' => 'sometimes|string',
            'cons' => 'sometimes|string',
            'images' => 'sometimes|array',
            'images.*' => 'image|mimes:jpeg,png,jpg|max:2048',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        // Check if already reviewed
        $existingReview = CustomerFeedback::where('user_id', $user->id)
            ->where('feedbackable_type', 'App\\Models\\Product')
            ->where('feedbackable_id', $orderItem->product_id)
            ->first();

        if ($existingReview) {
            return $this->errorResponse('You have already reviewed this product', 400);
        }

        $review = CustomerFeedback::create([
            'user_id' => $user->id,
            'feedbackable_type' => 'App\\Models\\Product',
            'feedbackable_id' => $orderItem->product_id,
            'rating' => $request->rating,
            'review_title' => $request->review_title,
            'review_text' => $request->review_text,
            'pros' => $request->pros,
            'cons' => $request->cons,
            'verified_purchase' => true,
            'is_approved' => false, // Requires admin approval
            'submitted_at' => now(),
        ]);

        // Handle image uploads
        if ($request->hasFile('images')) {
            $images = [];
            foreach ($request->file('images') as $image) {
                $path = $image->store('reviews/' . $review->id, 'public');
                $images[] = [
                    'name' => $image->getClientOriginalName(),
                    'path' => $path,
                ];
            }
            $review->images = $images;
            $review->save();
        }

        return $this->successResponse($review, 'Review submitted successfully', 201);
    }

    /**
     * Get order tracking information
     */
    public function getTrackingInfo(Request $request, $id)
    {
        $order = Order::findOrFail($id);
        $user = $request->user();

        // Check authorization
        if ($user->hasRole('user') && $order->user_id !== $user->id) {
            return $this->errorResponse('Unauthorized', 403);
        }

        // Get tracking info from shipping provider
        $trackingInfo = [
            'status' => $order->status,
            'estimated_delivery' => $order->created_at->addDays(5)->format('Y-m-d'),
            'tracking_number' => $order->tracking_number ?? null,
            'carrier' => $order->carrier ?? null,
            'events' => [
                [
                    'status' => 'Order Placed',
                    'location' => 'Online',
                    'timestamp' => $order->created_at->format('Y-m-d H:i:s'),
                ],
                // Add more tracking events
            ],
        ];

        return $this->successResponse($trackingInfo);
    }

    /**
     * Request order cancellation (Customer)
     */
    public function requestCancellation(Request $request, $id)
    {
        $order = Order::findOrFail($id);
        $user = $request->user();

        if ($order->user_id !== $user->id) {
            return $this->errorResponse('Unauthorized', 403);
        }

        if (!in_array($order->status, [Order::STATUS_PENDING, Order::STATUS_PROCESSING])) {
            return $this->errorResponse('Order cannot be cancelled', 400);
        }

        $validator = Validator::make($request->all(), [
            'reason' => 'required|string',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        // Create cancellation request (you might want a dedicated table for this)
        $order->cancellation_requested = true;
        $order->cancellation_reason = $request->reason;
        $order->save();

        // Notify admin
        // Notification::send($admins, new OrderCancellationRequested($order));

        return $this->successResponse($order, 'Cancellation request submitted successfully');
    }
}