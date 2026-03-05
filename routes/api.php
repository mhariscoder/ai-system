<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\API\AuthController;
use App\Http\Controllers\API\ProductController;
use App\Http\Controllers\API\CategoryController;
use App\Http\Controllers\API\OrderController;
use App\Http\Controllers\API\PaymentController;
use App\Http\Controllers\API\WishlistController;
use App\Http\Controllers\API\SupportTicketController;
use App\Http\Controllers\API\AdminController;
use App\Http\Controllers\API\ContactController;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
*/

// Auth routes
Route::post('/auth/register', [AuthController::class, 'register']);
Route::post('/auth/login', [AuthController::class, 'login']);

// Public product routes
Route::get('/products', [ProductController::class, 'index']);
Route::get('/products/{id}', [ProductController::class, 'show']);

// Public category routes
Route::get('/categories', [CategoryController::class, 'index']);
Route::get('/categories/{slug}', [CategoryController::class, 'show']);

// Order tracking (public)
Route::post('/orders/track', [OrderController::class, 'trackOrder']);

// Payment methods (public)
Route::get('/payment-methods', [PaymentController::class, 'getPaymentMethods']);

// Contact form (public)
Route::post('/contact', [ContactController::class, 'store']);

// Stripe webhook (public)
Route::post('/stripe/webhook', [PaymentController::class, 'handleWebhook']);

// Protected routes
Route::middleware('auth:sanctum')->group(function () {
    // Auth
    Route::post('/auth/logout', [AuthController::class, 'logout']);
    Route::get('/auth/me', [AuthController::class, 'me']);
    Route::put('/auth/profile', [AuthController::class, 'updateProfile']);
    Route::post('/auth/avatar', [AuthController::class, 'uploadAvatar']);

    // Checkout & Payment
    Route::post('/checkout/session', [PaymentController::class, 'createCheckoutSession']);
    Route::post('/payment/intent', [PaymentController::class, 'createPaymentIntent']);
    Route::post('/payment/confirm', [PaymentController::class, 'confirmPayment']);

    // Customer routes (User role)
    Route::middleware(['role:user'])->group(function () {
        // Orders
        Route::get('/orders/my', [OrderController::class, 'myOrders']);
        Route::get('/orders/{id}', [OrderController::class, 'show']);
        Route::post('/orders/{id}/cancel', [OrderController::class, 'cancel']);
        Route::post('/orders/{id}/cancel-request', [OrderController::class, 'requestCancellation']);
        Route::get('/orders/{id}/invoice', [OrderController::class, 'getInvoice']);
        Route::get('/orders/{id}/tracking', [OrderController::class, 'getTrackingInfo']);
        Route::post('/orders/{id}/items/{itemId}/review', [OrderController::class, 'addReview']);
        
        // Wishlist
        Route::get('/wishlist', [WishlistController::class, 'index']);
        Route::post('/wishlist', [WishlistController::class, 'store']);
        Route::delete('/wishlist/{id}', [WishlistController::class, 'destroy']);
        Route::delete('/wishlist/clear/all', [WishlistController::class, 'clear']);
        
        // Support Tickets
        Route::get('/tickets', [SupportTicketController::class, 'index']);
        Route::post('/tickets', [SupportTicketController::class, 'store']);
        Route::get('/tickets/{id}', [SupportTicketController::class, 'show']);
        Route::post('/tickets/{id}/messages', [SupportTicketController::class, 'addMessage']);
    });

    // Vendor routes
    Route::prefix('vendor')->middleware(['role:vendor'])->group(function () {
        // Dashboard
        Route::get('/dashboard', [AdminController::class, 'vendorDashboard']);
        
        // Products management
        Route::get('/products', [ProductController::class, 'vendorProducts']);
        Route::post('/products', [ProductController::class, 'store']);
        Route::put('/products/{id}', [ProductController::class, 'update']);
        Route::delete('/products/{id}', [ProductController::class, 'destroy']);
        Route::post('/products/{id}/images', [ProductController::class, 'uploadImages']);
        Route::delete('/products/{id}/images/{imageId}', [ProductController::class, 'deleteImage']);
        
        // Orders management
        Route::get('/orders', [OrderController::class, 'vendorOrders']);
        Route::get('/orders/{id}', [OrderController::class, 'show']);
        Route::put('/orders/{id}/status', [OrderController::class, 'updateStatus']);
    });

    // Admin routes
    Route::prefix('admin')->middleware(['role:admin'])->group(function () {
        // Dashboard
        Route::get('/dashboard', [AdminController::class, 'dashboard']);
        
        // User management
        Route::get('/users', [AdminController::class, 'users']);
        Route::get('/vendors', [AdminController::class, 'vendors']);
        Route::put('/users/{id}/role', [AdminController::class, 'updateUserRole']);
        Route::put('/users/{id}/toggle-status', [AdminController::class, 'toggleUserStatus']);
        
        // Order management
        Route::get('/orders', [OrderController::class, 'index']);
        Route::put('/orders/{id}/status', [OrderController::class, 'updateStatus']);
        Route::post('/orders/{id}/refund', [AdminController::class, 'refundOrder']);
        
        // Category management
        Route::post('/categories', [CategoryController::class, 'store']);
        Route::put('/categories/{id}', [CategoryController::class, 'update']);
        Route::delete('/categories/{id}', [CategoryController::class, 'destroy']);
        
        // Reports
        Route::get('/reports/sales', [AdminController::class, 'salesReport']);
        Route::get('/reports/products', [AdminController::class, 'productReport']);
        Route::get('/reports/customers', [AdminController::class, 'customerReport']);
        Route::get('/reports/export/{type}', [AdminController::class, 'exportReport']);
        
        // Settings
        Route::get('/settings', [AdminController::class, 'getSettings']);
        Route::put('/settings', [AdminController::class, 'updateSettings']);
        
        // Support Tickets management
        Route::get('/tickets', [SupportTicketController::class, 'adminIndex']);
        Route::put('/tickets/{id}/status', [SupportTicketController::class, 'updateStatus']);
        Route::post('/tickets/{id}/assign', [SupportTicketController::class, 'assign']);

        // Reviews moderation
        Route::get('/reviews', [AdminController::class, 'getReviews']);
        Route::put('/reviews/{id}/approve', [AdminController::class, 'approveReview']);
        Route::delete('/reviews/{id}', [AdminController::class, 'deleteReview']);

        // Transactions
        Route::get('/transactions', [AdminController::class, 'transactions']);
        Route::get('/transactions/{id}', [AdminController::class, 'showTransaction']);
    });
});