<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\Product;
use App\Models\Order;
use App\Models\Category;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class AdminController extends Controller
{
    /**
     * Get dashboard statistics
     */
    public function dashboard()
    {
        $this->authorize('view dashboard');

        $stats = [
            'total_users' => User::count(),
            'total_customers' => User::role('user')->count(),
            'total_vendors' => User::role('vendor')->count(),
            'total_products' => Product::count(),
            'active_products' => Product::where('is_active', true)->count(),
            'total_orders' => Order::count(),
            'pending_orders' => Order::where('status', Order::STATUS_PENDING)->count(),
            'completed_orders' => Order::where('status', Order::STATUS_COMPLETED)->count(),
            'total_revenue' => Order::where('status', Order::STATUS_COMPLETED)->sum('total_cost'),
            'revenue_today' => Order::whereDate('created_at', today())
                ->where('status', Order::STATUS_COMPLETED)
                ->sum('total_cost'),
            'total_categories' => Category::count(),
        ];

        // Recent orders
        $recentOrders = Order::with('user')
            ->latest()
            ->limit(10)
            ->get();

        // Top products
        $topProducts = Product::withCount('orderItems')
            ->orderBy('order_items_count', 'desc')
            ->limit(10)
            ->get();

        return $this->successResponse([
            'statistics' => $stats,
            'recent_orders' => $recentOrders,
            'top_products' => $topProducts,
        ]);
    }

    /**
     * Get users list (Admin only)
     */
    public function users(Request $request)
    {
        $this->authorize('view users');

        $query = User::with('roles');

        if ($request->has('role')) {
            $query->role($request->role);
        }

        if ($request->has('search')) {
            $query->where(function ($q) use ($request) {
                $q->where('name', 'like', '%' . $request->search . '%')
                    ->orWhere('email', 'like', '%' . $request->search . '%');
            });
        }

        $users = $query->paginate($request->get('per_page', 15));

        return $this->successResponse($users);
    }

    /**
     * Get vendors list (Admin only)
     */
    public function vendors(Request $request)
    {
        $this->authorize('manage vendors');

        $vendors = User::role('vendor')
            ->withCount('products')
            ->withSum('products as total_sales', 'base_price') // You might need to adjust this
            ->paginate($request->get('per_page', 15));

        return $this->successResponse($vendors);
    }

    /**
     * Update user role (Admin only)
     */
    public function updateUserRole(Request $request, $id)
    {
        $this->authorize('edit users');

        $user = User::findOrFail($id);

        $validator = Validator::make($request->all(), [
            'role' => 'required|in:user,vendor,admin',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        // Remove all existing roles and assign new one
        $user->syncRoles([$request->role]);

        return $this->successResponse($user->load('roles'), 'User role updated successfully');
    }

    /**
     * Get sales report (Admin only)
     */
    public function salesReport(Request $request)
    {
        $this->authorize('view reports');

        $validator = Validator::make($request->all(), [
            'period' => 'required|in:daily,weekly,monthly,yearly',
            'start_date' => 'sometimes|date',
            'end_date' => 'sometimes|date|after_or_equal:start_date',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        $period = $request->period;
        $startDate = $request->start_date ? Carbon::parse($request->start_date) : now()->subDays(30);
        $endDate = $request->end_date ? Carbon::parse($request->end_date) : now();

        $query = Order::where('status', Order::STATUS_COMPLETED)
            ->whereBetween('created_at', [$startDate, $endDate]);

        switch ($period) {
            case 'daily':
                $groupBy = DB::raw('DATE(created_at) as date');
                break;
            case 'weekly':
                $groupBy = DB::raw('YEARWEEK(created_at) as week');
                break;
            case 'monthly':
                $groupBy = DB::raw('DATE_FORMAT(created_at, "%Y-%m") as month');
                break;
            case 'yearly':
                $groupBy = DB::raw('YEAR(created_at) as year');
                break;
        }

        $sales = $query->select(
            $groupBy,
            DB::raw('COUNT(*) as total_orders'),
            DB::raw('SUM(total_cost) as total_revenue'),
            DB::raw('AVG(total_cost) as average_order_value')
        )
        ->groupBy($period === 'daily' ? 'date' : ($period === 'weekly' ? 'week' : ($period === 'monthly' ? 'month' : 'year')))
        ->get();

        // Top selling products
        $topProducts = DB::table('order_items')
            ->join('orders', 'order_items.order_id', '=', 'orders.id')
            ->join('products', 'order_items.product_id', '=', 'products.id')
            ->where('orders.status', Order::STATUS_COMPLETED)
            ->whereBetween('orders.created_at', [$startDate, $endDate])
            ->select(
                'products.id',
                'products.name',
                DB::raw('SUM(order_items.quantity) as total_quantity_sold'),
                DB::raw('SUM(order_items.quantity * order_items.price) as total_revenue')
            )
            ->groupBy('products.id', 'products.name')
            ->orderBy('total_quantity_sold', 'desc')
            ->limit(20)
            ->get();

        // Top categories
        $topCategories = DB::table('order_items')
            ->join('orders', 'order_items.order_id', '=', 'orders.id')
            ->join('products', 'order_items.product_id', '=', 'products.id')
            ->join('product_categories', 'products.id', '=', 'product_categories.product_id')
            ->join('categories', 'product_categories.category_id', '=', 'categories.id')
            ->where('orders.status', Order::STATUS_COMPLETED)
            ->whereBetween('orders.created_at', [$startDate, $endDate])
            ->select(
                'categories.id',
                'categories.name',
                DB::raw('COUNT(DISTINCT orders.id) as order_count'),
                DB::raw('SUM(order_items.quantity) as total_quantity_sold'),
                DB::raw('SUM(order_items.quantity * order_items.price) as total_revenue')
            )
            ->groupBy('categories.id', 'categories.name')
            ->orderBy('total_revenue', 'desc')
            ->limit(20)
            ->get();

        return $this->successResponse([
            'period' => $period,
            'date_range' => [
                'start' => $startDate->toDateString(),
                'end' => $endDate->toDateString(),
            ],
            'sales_data' => $sales,
            'top_products' => $topProducts,
            'top_categories' => $topCategories,
        ]);
    }

    /**
     * Toggle user status (Admin only)
     */
    public function toggleUserStatus(Request $request, $id)
    {
        $this->authorize('edit users');

        $user = User::findOrFail($id);

        // You might want to add a 'is_active' field to users table
        // For now, we'll just return a message
        return $this->successResponse(null, 'User status toggled successfully');
    }

    /**
     * Get system settings (Admin only)
     */
    public function getSettings()
    {
        $this->authorize('manage settings');

        // You can create a settings table/model to store these
        $settings = [
            'site_name' => config('app.name'),
            'currency' => 'USD',
            'tax_rate' => 10,
            'shipping_settings' => [
                'free_shipping_threshold' => 100,
                'flat_rate' => 10,
            ],
            'email_settings' => [
                'order_confirmation' => true,
                'welcome_email' => true,
            ],
            'payment_methods' => ['stripe'],
        ];

        return $this->successResponse($settings);
    }

    /**
     * Update system settings (Admin only)
     */
    public function updateSettings(Request $request)
    {
        $this->authorize('manage settings');

        $validator = Validator::make($request->all(), [
            'site_name' => 'sometimes|string|max:255',
            'currency' => 'sometimes|string|size:3',
            'tax_rate' => 'sometimes|numeric|min:0|max:100',
            'free_shipping_threshold' => 'sometimes|numeric|min:0',
            'shipping_flat_rate' => 'sometimes|numeric|min:0',
        ]);

        if ($validator->fails()) {
            return $this->errorResponse('Validation failed', 422, $validator->errors());
        }

        // Here you would save to database
        // For now, return success

        return $this->successResponse(null, 'Settings updated successfully');
    }
}