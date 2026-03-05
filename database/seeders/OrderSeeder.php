<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Product;
use App\Models\Transaction;
use Illuminate\Support\Str;

class OrderSeeder extends Seeder
{
    public function run(): void
    {
        $customers = User::role('user')->get();
        $products = Product::all();

        $statuses = [
            Order::STATUS_PENDING,
            Order::STATUS_PROCESSING,
            Order::STATUS_COMPLETED,
            Order::STATUS_CANCELLED,
        ];

        foreach ($customers as $customer) {
            // Create 2-5 orders per customer
            $orderCount = rand(2, 5);

            for ($i = 0; $i < $orderCount; $i++) {
                $orderItems = [];
                $subtotal = 0;
                $itemCount = rand(1, 4);

                // Select random products for order
                $selectedProducts = $products->random(min($itemCount, $products->count()));

                foreach ($selectedProducts as $product) {
                    $quantity = rand(1, 3);
                    $price = $product->final_price;
                    $itemTotal = $price * $quantity;
                    $subtotal += $itemTotal;

                    $orderItems[] = [
                        'product_id' => $product->id,
                        'product_name' => $product->name,
                        'quantity' => $quantity,
                        'price' => $price,
                        'files' => [],
                    ];
                }

                $shippingCost = rand(0, 20);
                $total = $subtotal + $shippingCost;
                $status = $statuses[array_rand($statuses)];

                $order = Order::create([
                    'user_id' => $customer->id,
                    'is_guest' => false,
                    'external_id' => Str::uuid(),
                    'payment_intent_id' => 'pi_' . Str::random(24),
                    'customer_name' => $customer->name,
                    'customer_email' => $customer->email,
                    'customer_phone' => '+1234567890',
                    'address' => '123 Main St',
                    'city' => 'New York',
                    'state_code' => 'NY',
                    'country_code' => 'US',
                    'zip' => '10001',
                    'subtotal' => $subtotal,
                    'shipping_cost' => $shippingCost,
                    'total_cost' => $total,
                    'status' => $status,
                    'items_payload' => $orderItems,
                    'created_at' => now()->subDays(rand(1, 60)),
                ]);

                // Create order items
                foreach ($orderItems as $item) {
                    OrderItem::create([
                        'order_id' => $order->id,
                        'product_id' => $item['product_id'],
                        'product_name' => $item['product_name'],
                        'quantity' => $item['quantity'],
                        'price' => $item['price'],
                        'files' => $item['files'],
                        'created_at' => $order->created_at,
                    ]);
                }

                // Create transaction for completed orders
                if ($status === Order::STATUS_COMPLETED) {
                    Transaction::create([
                        'transaction_id' => 'txn_' . Str::random(24),
                        'user_id' => $customer->id,
                        'order_id' => $order->id,
                        'amount' => $total,
                        'currency' => 'USD',
                        'payment_method' => 'stripe',
                        'status' => 'completed',
                        'risk_score' => rand(1, 100) / 100,
                        'risk_level' => $this->getRiskLevel(),
                        'ip_address' => '192.168.1.' . rand(1, 255),
                        'country_code' => 'US',
                        'transaction_date' => $order->created_at,
                        'created_at' => $order->created_at,
                    ]);
                }

                $this->command->info("Order created for {$customer->name}");
            }
        }
    }

    private function getRiskLevel(): string
    {
        $levels = ['low', 'medium', 'high'];
        return $levels[array_rand($levels)];
    }
}