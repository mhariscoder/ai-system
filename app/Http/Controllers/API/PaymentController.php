<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Models\Transaction;
use App\Models\Product;
use App\Models\CartTracking;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Str;
use Stripe\Stripe;
use Stripe\PaymentIntent;
use Stripe\Checkout\Session as StripeSession;

class PaymentController extends Controller
{
    public function __construct()
    {
        Stripe::setApiKey(config('services.stripe.secret'));
    }

    /**
     * Create checkout session (For frontend checkout)
     */
    public function createCheckoutSession(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'items' => 'required|array|min:1',
            'items.*.product_id' => 'required|exists:products,id',
            'items.*.variant_id' => 'nullable|exists:product_variations,id',
            'items.*.quantity' => 'required|integer|min:1',
            'items.*.files' => 'sometimes|array',
            'success_url' => 'required|url',
            'cancel_url' => 'required|url',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $user = $request->user();
        $lineItems = [];
        $orderItems = [];
        $subtotal = 0;

        foreach ($request->items as $item) {
            $product = Product::with('vendor')->findOrFail($item['product_id']);
            
            if (!$product->is_active) {
                return $this->errorResponse("Product {$product->name} is not available", 400);
            }

            if ($product->manage_stock && $product->stock_quantity < $item['quantity']) {
                return $this->errorResponse("Insufficient stock for {$product->name}", 400);
            }

            $price = $product->final_price;
            $itemTotal = $price * $item['quantity'];
            $subtotal += $itemTotal;

            $lineItems[] = [
                'price_data' => [
                    'currency' => strtolower($product->currency ?? 'usd'),
                    'product_data' => [
                        'name' => $product->name,
                        'description' => Str::limit($product->description, 100),
                        'metadata' => [
                            'product_id' => $product->id,
                            'vendor_id' => $product->vendor_id,
                        ],
                    ],
                    'unit_amount' => (int)($price * 100), // Convert to cents
                ],
                'quantity' => $item['quantity'],
            ];

            $orderItems[] = [
                'product_id' => $product->id,
                'variant_id' => $item['variant_id'] ?? null,
                'product_name' => $product->name,
                'quantity' => $item['quantity'],
                'price' => $price,
                'files' => $item['files'] ?? [],
            ];
        }

        // Calculate shipping (you can implement your own logic)
        $shippingCost = $this->calculateShipping($subtotal);
        $total = $subtotal + $shippingCost;

        // Create Stripe Checkout Session
        try {
            $session = StripeSession::create([
                'payment_method_types' => ['card'],
                'line_items' => $lineItems,
                'mode' => 'payment',
                'success_url' => $request->success_url . '?session_id={CHECKOUT_SESSION_ID}',
                'cancel_url' => $request->cancel_url,
                'customer_email' => $user?->email,
                'client_reference_id' => $user?->id,
                'metadata' => [
                    'user_id' => $user?->id,
                    'subtotal' => $subtotal,
                    'shipping_cost' => $shippingCost,
                    'total' => $total,
                    'items' => json_encode($orderItems),
                ],
                'shipping_options' => [
                    [
                        'shipping_rate_data' => [
                            'type' => 'fixed_amount',
                            'fixed_amount' => [
                                'amount' => (int)($shippingCost * 100),
                                'currency' => 'usd',
                            ],
                            'display_name' => 'Standard Shipping',
                            'delivery_estimate' => [
                                'minimum' => ['unit' => 'business_day', 'value' => 3],
                                'maximum' => ['unit' => 'business_day', 'value' => 5],
                            ],
                        ],
                    ],
                ],
            ]);

            // Track cart abandonment
            if ($user) {
                foreach ($orderItems as $item) {
                    CartTracking::create([
                        'user_id' => $user->id,
                        'session_id' => $session->id,
                        'product_id' => $item['product_id'],
                        'variation_id' => $item['variant_id'],
                        'quantity' => $item['quantity'],
                        'price' => $item['price'],
                        'action' => 'add',
                        'cart_value' => $total,
                        'cart_count' => count($orderItems),
                        'occurred_at' => now(),
                    ]);
                }
            }

            return $this->successResponse([
                'session_id' => $session->id,
                'session_url' => $session->url,
                'public_key' => config('services.stripe.key'),
            ], 'Checkout session created successfully');

        } catch (\Exception $e) {
            return $this->errorResponse('Failed to create checkout session: ' . $e->getMessage(), 500);
        }
    }

    /**
     * Create payment intent (For custom checkout flow)
     */
    public function createPaymentIntent(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'items' => 'required|array|min:1',
            'items.*.product_id' => 'required|exists:products,id',
            'items.*.variant_id' => 'nullable|exists:product_variations,id',
            'items.*.quantity' => 'required|integer|min:1',
            'shipping_address' => 'required|array',
            'shipping_address.name' => 'required|string',
            'shipping_address.email' => 'required|email',
            'shipping_address.phone' => 'required|string',
            'shipping_address.address' => 'required|string',
            'shipping_address.city' => 'required|string',
            'shipping_address.state' => 'required|string',
            'shipping_address.country' => 'required|string',
            'shipping_address.zip' => 'required|string',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $user = $request->user();
        $subtotal = 0;
        $orderItems = [];

        foreach ($request->items as $item) {
            $product = Product::findOrFail($item['product_id']);
            
            if (!$product->is_active) {
                return $this->errorResponse("Product {$product->name} is not available", 400);
            }

            if ($product->manage_stock && $product->stock_quantity < $item['quantity']) {
                return $this->errorResponse("Insufficient stock for {$product->name}", 400);
            }

            $price = $product->final_price;
            $subtotal += $price * $item['quantity'];

            $orderItems[] = [
                'product_id' => $product->id,
                'variant_id' => $item['variant_id'] ?? null,
                'product_name' => $product->name,
                'quantity' => $item['quantity'],
                'price' => $price,
                'files' => $item['files'] ?? [],
            ];
        }

        $shippingCost = $this->calculateShipping($request->shipping_address, $subtotal);
        $total = $subtotal + $shippingCost;

        try {
            // Create Payment Intent
            $paymentIntent = PaymentIntent::create([
                'amount' => (int)($total * 100),
                'currency' => 'usd',
                'payment_method_types' => ['card'],
                'metadata' => [
                    'user_id' => $user?->id,
                    'subtotal' => $subtotal,
                    'shipping_cost' => $shippingCost,
                    'items_count' => count($orderItems),
                ],
                'shipping' => [
                    'name' => $request->shipping_address['name'],
                    'phone' => $request->shipping_address['phone'],
                    'address' => [
                        'line1' => $request->shipping_address['address'],
                        'city' => $request->shipping_address['city'],
                        'state' => $request->shipping_address['state'],
                        'country' => $request->shipping_address['country'],
                        'postal_code' => $request->shipping_address['zip'],
                    ],
                ],
            ]);

            // Store payment intent data temporarily (you can use cache or a temporary table)
            cache()->put('payment_intent_' . $paymentIntent->id, [
                'user_id' => $user?->id,
                'items' => $orderItems,
                'subtotal' => $subtotal,
                'shipping_cost' => $shippingCost,
                'total' => $total,
                'shipping_address' => $request->shipping_address,
                'expires_at' => now()->addHours(1),
            ], now()->addHours(1));

            return $this->successResponse([
                'client_secret' => $paymentIntent->client_secret,
                'payment_intent_id' => $paymentIntent->id,
                'public_key' => config('services.stripe.key'),
                'amount' => $total,
                'currency' => 'usd',
            ], 'Payment intent created successfully');

        } catch (\Exception $e) {
            return $this->errorResponse('Failed to create payment intent: ' . $e->getMessage(), 500);
        }
    }

    /**
     * Confirm payment and create order
     */
    public function confirmPayment(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'payment_intent_id' => 'required|string',
            'shipping_address' => 'required|array',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        try {
            // Retrieve payment intent from Stripe
            $paymentIntent = PaymentIntent::retrieve($request->payment_intent_id);

            if ($paymentIntent->status !== 'succeeded') {
                return $this->errorResponse('Payment not successful', 400);
            }

            // Get stored order data
            $orderData = cache()->get('payment_intent_' . $request->payment_intent_id);
            
            if (!$orderData) {
                return $this->errorResponse('Order data expired or not found', 404);
            }

            // Create order
            $order = Order::create([
                'user_id' => $orderData['user_id'],
                'is_guest' => !$orderData['user_id'],
                'external_id' => Str::uuid(),
                'payment_intent_id' => $paymentIntent->id,
                'customer_name' => $request->shipping_address['name'],
                'customer_email' => $request->shipping_address['email'],
                'customer_phone' => $request->shipping_address['phone'],
                'address' => $request->shipping_address['address'],
                'city' => $request->shipping_address['city'],
                'state_code' => $request->shipping_address['state'],
                'country_code' => $request->shipping_address['country'],
                'zip' => $request->shipping_address['zip'],
                'subtotal' => $orderData['subtotal'],
                'shipping_cost' => $orderData['shipping_cost'],
                'total_cost' => $orderData['total'],
                'status' => Order::STATUS_PROCESSING,
                'items_payload' => $orderData['items'],
                'response' => $paymentIntent->toArray(),
            ]);

            // Create order items and update stock
            foreach ($orderData['items'] as $item) {
                $order->items()->create([
                    'product_id' => $item['product_id'],
                    'variant_id' => $item['variant_id'],
                    'product_name' => $item['product_name'],
                    'quantity' => $item['quantity'],
                    'price' => $item['price'],
                    'files' => $item['files'],
                ]);

                // Update stock
                $product = Product::find($item['product_id']);
                if ($product && $product->manage_stock) {
                    $product->decrement('stock_quantity', $item['quantity']);
                }
            }

            // Create transaction record
            $transaction = Transaction::create([
                'transaction_id' => $paymentIntent->id,
                'user_id' => $orderData['user_id'],
                'order_id' => $order->id,
                'amount' => $orderData['total'],
                'currency' => strtoupper($paymentIntent->currency),
                'payment_method' => 'stripe',
                'status' => 'completed',
                'risk_score' => $this->calculateRiskScore($request),
                'risk_level' => $this->determineRiskLevel($request),
                'ip_address' => $request->ip(),
                'user_agent' => $request->userAgent(),
                'session_id' => session()->getId(),
                'country_code' => $request->shipping_address['country'],
                'transaction_date' => now(),
            ]);

            // Clear cached data
            cache()->forget('payment_intent_' . $request->payment_intent_id);

            // Update cart tracking
            CartTracking::where('session_id', session()->getId())
                ->orWhere('user_id', $orderData['user_id'])
                ->update(['converted_at' => now()]);

            return $this->successResponse([
                'order' => $order->load('items'),
                'transaction' => $transaction,
            ], 'Payment confirmed and order created successfully');

        } catch (\Exception $e) {
            return $this->errorResponse('Failed to confirm payment: ' . $e->getMessage(), 500);
        }
    }

    /**
     * Handle Stripe webhook
     */
    public function handleWebhook(Request $request)
    {
        $payload = $request->getContent();
        $sigHeader = $request->header('Stripe-Signature');
        $endpointSecret = config('services.stripe.webhook_secret');

        try {
            $event = \Stripe\Webhook::constructEvent(
                $payload, $sigHeader, $endpointSecret
            );
        } catch (\UnexpectedValueException $e) {
            return response()->json(['error' => 'Invalid payload'], 400);
        } catch (\Stripe\Exception\SignatureVerificationException $e) {
            return response()->json(['error' => 'Invalid signature'], 400);
        }

        switch ($event->type) {
            case 'payment_intent.succeeded':
                $paymentIntent = $event->data->object;
                $this->handleSuccessfulPayment($paymentIntent);
                break;

            case 'payment_intent.payment_failed':
                $paymentIntent = $event->data->object;
                $this->handleFailedPayment($paymentIntent);
                break;

            case 'checkout.session.completed':
                $session = $event->data->object;
                $this->handleCheckoutSessionCompleted($session);
                break;

            case 'charge.refunded':
                $charge = $event->data->object;
                $this->handleRefund($charge);
                break;

            default:
                // Unexpected event type
                return response()->json(['error' => 'Unexpected event type'], 400);
        }

        return response()->json(['status' => 'success']);
    }

    /**
     * Handle successful payment
     */
    private function handleSuccessfulPayment($paymentIntent)
    {
        // Update transaction status
        Transaction::where('transaction_id', $paymentIntent->id)
            ->update(['status' => 'completed']);

        // Update order status if exists
        Order::where('payment_intent_id', $paymentIntent->id)
            ->update(['status' => Order::STATUS_PROCESSING]);
    }

    /**
     * Handle failed payment
     */
    private function handleFailedPayment($paymentIntent)
    {
        // Update transaction status
        Transaction::where('transaction_id', $paymentIntent->id)
            ->update(['status' => 'failed']);

        // Update order status if exists
        Order::where('payment_intent_id', $paymentIntent->id)
            ->update(['status' => Order::STATUS_FAILED]);
    }

    /**
     * Handle checkout session completed
     */
    private function handleCheckoutSessionCompleted($session)
    {
        $metadata = $session->metadata;
        $shippingDetails = $session->shipping_details;

        if (!$shippingDetails) {
            return;
        }

        $order = Order::create([
            'user_id' => $metadata['user_id'] ?? null,
            'is_guest' => !isset($metadata['user_id']),
            'external_id' => Str::uuid(),
            'payment_intent_id' => $session->payment_intent,
            'customer_name' => $shippingDetails->name,
            'customer_email' => $session->customer_email,
            'customer_phone' => $shippingDetails->phone,
            'address' => $shippingDetails->address->line1,
            'city' => $shippingDetails->address->city,
            'state_code' => $shippingDetails->address->state,
            'country_code' => $shippingDetails->address->country,
            'zip' => $shippingDetails->address->postal_code,
            'subtotal' => $metadata['subtotal'],
            'shipping_cost' => $metadata['shipping_cost'],
            'total_cost' => $metadata['total'],
            'status' => Order::STATUS_PROCESSING,
            'items_payload' => json_decode($metadata['items'], true),
        ]);

        // Create transaction
        Transaction::create([
            'transaction_id' => $session->payment_intent,
            'user_id' => $metadata['user_id'] ?? null,
            'order_id' => $order->id,
            'amount' => $metadata['total'],
            'currency' => strtoupper($session->currency),
            'payment_method' => 'stripe',
            'status' => 'completed',
            'transaction_date' => now(),
        ]);
    }

    /**
     * Handle refund
     */
    private function handleRefund($charge)
    {
        $paymentIntentId = $charge->payment_intent;

        // Update transaction status
        Transaction::where('transaction_id', $paymentIntentId)
            ->update(['status' => 'refunded']);

        // Update order status
        Order::where('payment_intent_id', $paymentIntentId)
            ->update(['status' => Order::STATUS_REFUNDED]);
    }

    /**
     * Get payment methods
     */
    public function getPaymentMethods()
    {
        return $this->successResponse([
            'methods' => [
                [
                    'id' => 'stripe',
                    'name' => 'Credit/Debit Card',
                    'provider' => 'stripe',
                    'icon' => '/images/payments/visa-mastercard.svg',
                ],
                [
                    'id' => 'paypal',
                    'name' => 'PayPal',
                    'provider' => 'paypal',
                    'icon' => '/images/payments/paypal.svg',
                ],
            ],
            'config' => [
                'stripe_public_key' => config('services.stripe.key'),
                'currency' => 'USD',
            ],
        ]);
    }

    /**
     * Calculate shipping cost
     */
    private function calculateShipping($address = null, $subtotal = 0)
    {
        // Free shipping over $100
        if ($subtotal > 100) {
            return 0;
        }

        // Flat rate shipping
        return 10.00;
    }

    /**
     * Calculate risk score
     */
    private function calculateRiskScore(Request $request): float
    {
        $score = 0.5; // Base score

        // Check for VPN/proxy (you'd implement actual checking)
        if ($this->isVpn($request->ip())) {
            $score += 0.2;
        }

        // Check for high-risk country
        $highRiskCountries = ['XX', 'YY']; // Add actual high-risk countries
        if (in_array($request->input('shipping_address.country'), $highRiskCountries)) {
            $score += 0.2;
        }

        // Check for mismatched addresses
        // Add your logic here

        return min($score, 1.0);
    }

    /**
     * Determine risk level
     */
    private function determineRiskLevel(Request $request): string
    {
        $score = $this->calculateRiskScore($request);

        if ($score < 0.3) return 'low';
        if ($score < 0.6) return 'medium';
        if ($score < 0.8) return 'high';
        return 'critical';
    }

    /**
     * Check if IP is VPN (placeholder)
     */
    private function isVpn($ip): bool
    {
        // Implement VPN detection logic
        // You can use services like ipapi.co, ip2location, etc.
        return false;
    }
}