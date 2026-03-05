<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\Product;
use App\Models\Category;
use App\Models\ProductVariation;
use Illuminate\Support\Str;

class ProductSeeder extends Seeder
{
    public function run(): void
    {
        $vendors = User::role('vendor')->get();
        $categories = Category::whereNotNull('parent_id')->get();

        $productsByVendor = [
            // Tech Gadgets Store products
            [
                'vendor_index' => 0,
                'products' => [
                    [
                        'name' => 'iPhone 15 Pro Max',
                        'description' => 'Latest Apple iPhone with A17 Pro chip, titanium design',
                        'base_price' => 1199.99,
                        'sale_price' => 1099.99,
                        'sku' => 'IP15PM-001',
                        'stock_quantity' => 50,
                        'brand' => 'Apple',
                        'categories' => ['Smartphones'],
                    ],
                    [
                        'name' => 'Samsung Galaxy S24 Ultra',
                        'description' => 'Premium Android smartphone with AI features',
                        'base_price' => 1299.99,
                        'sku' => 'SGS24-001',
                        'stock_quantity' => 45,
                        'brand' => 'Samsung',
                        'categories' => ['Smartphones'],
                    ],
                    [
                        'name' => 'MacBook Pro 16"',
                        'description' => 'Powerful laptop for professionals',
                        'base_price' => 2499.99,
                        'sku' => 'MBP16-001',
                        'stock_quantity' => 30,
                        'brand' => 'Apple',
                        'categories' => ['Laptops'],
                    ],
                    [
                        'name' => 'Sony WH-1000XM5',
                        'description' => 'Industry-leading noise cancelling headphones',
                        'base_price' => 399.99,
                        'sale_price' => 349.99,
                        'sku' => 'SONY-WH1000',
                        'stock_quantity' => 100,
                        'brand' => 'Sony',
                        'categories' => ['Headphones'],
                    ],
                    [
                        'name' => 'iPad Pro 12.9"',
                        'description' => 'M2 chip, Liquid Retina XDR display',
                        'base_price' => 1099.99,
                        'sku' => 'IPADPRO-001',
                        'stock_quantity' => 40,
                        'brand' => 'Apple',
                        'categories' => ['Tablets'],
                    ],
                ]
            ],
            // Fashion Hub products
            [
                'vendor_index' => 1,
                'products' => [
                    [
                        'name' => 'Men\'s Classic Fit Suit',
                        'description' => 'Elegant two-piece suit for formal occasions',
                        'base_price' => 399.99,
                        'sale_price' => 299.99,
                        'sku' => 'MSUIT-001',
                        'stock_quantity' => 30,
                        'brand' => 'Classic Wear',
                        'categories' => ["Men's Clothing"],
                    ],
                    [
                        'name' => 'Women\'s Summer Dress',
                        'description' => 'Floral print dress perfect for summer',
                        'base_price' => 89.99,
                        'sku' => 'WDRESS-001',
                        'stock_quantity' => 75,
                        'brand' => 'Summer Style',
                        'categories' => ["Women's Clothing"],
                    ],
                    [
                        'name' => 'Designer Handbag',
                        'description' => 'Genuine leather handbag',
                        'base_price' => 299.99,
                        'sku' => 'BAG-001',
                        'stock_quantity' => 25,
                        'brand' => 'Luxury Wear',
                        'categories' => ['Accessories'],
                    ],
                    [
                        'name' => 'Running Shoes',
                        'description' => 'Comfortable running shoes for men',
                        'base_price' => 129.99,
                        'sku' => 'SHOE-RUN-001',
                        'stock_quantity' => 60,
                        'brand' => 'SportFit',
                        'categories' => ['Shoes', 'Sportswear'],
                    ],
                ]
            ],
            // Home & Living products
            [
                'vendor_index' => 2,
                'products' => [
                    [
                        'name' => 'Sectional Sofa',
                        'description' => 'Comfortable L-shaped sectional sofa',
                        'base_price' => 899.99,
                        'sale_price' => 749.99,
                        'sku' => 'SOFA-001',
                        'stock_quantity' => 15,
                        'brand' => 'Comfort Living',
                        'categories' => ['Furniture'],
                    ],
                    [
                        'name' => 'Queen Size Bed Frame',
                        'description' => 'Modern platform bed with storage',
                        'base_price' => 599.99,
                        'sku' => 'BED-001',
                        'stock_quantity' => 20,
                        'brand' => 'SleepWell',
                        'categories' => ['Furniture'],
                    ],
                    [
                        'name' => 'Non-Stick Cookware Set',
                        'description' => '10-piece cookware set',
                        'base_price' => 199.99,
                        'sku' => 'COOK-001',
                        'stock_quantity' => 50,
                        'brand' => 'KitchenPro',
                        'categories' => ['Kitchen'],
                    ],
                    [
                        'name' => 'Egyptian Cotton Sheets',
                        'description' => 'Luxury 1000 thread count sheets',
                        'base_price' => 159.99,
                        'sku' => 'SHEET-001',
                        'stock_quantity' => 40,
                        'brand' => 'Luxury Linens',
                        'categories' => ['Bedding'],
                    ],
                ]
            ],
            // Sports Equipment products
            [
                'vendor_index' => 3,
                'products' => [
                    [
                        'name' => 'Treadmill',
                        'description' => 'Foldable treadmill with incline',
                        'base_price' => 799.99,
                        'sku' => 'TREAD-001',
                        'stock_quantity' => 10,
                        'brand' => 'FitLife',
                        'categories' => ['Exercise Equipment'],
                    ],
                    [
                        'name' => 'Mountain Bike',
                        'description' => '21-speed mountain bike',
                        'base_price' => 499.99,
                        'sku' => 'BIKE-001',
                        'stock_quantity' => 25,
                        'brand' => 'TrailMaster',
                        'categories' => ['Cycling'],
                    ],
                    [
                        'name' => '4-Person Tent',
                        'description' => 'Waterproof camping tent',
                        'base_price' => 189.99,
                        'sku' => 'TENT-001',
                        'stock_quantity' => 30,
                        'brand' => 'OutdoorPro',
                        'categories' => ['Camping Gear'],
                    ],
                    [
                        'name' => 'Yoga Mat',
                        'description' => 'Non-slip exercise mat',
                        'base_price' => 29.99,
                        'sku' => 'YOGA-001',
                        'stock_quantity' => 100,
                        'brand' => 'ZenFit',
                        'categories' => ['Yoga'],
                    ],
                ]
            ],
        ];

        foreach ($productsByVendor as $vendorProducts) {
            $vendor = $vendors[$vendorProducts['vendor_index']] ?? $vendors->first();

            foreach ($vendorProducts['products'] as $productData) {
                $categoryIds = [];
                foreach ($productData['categories'] as $categoryName) {
                    $category = Category::where('name', $categoryName)->first();
                    if ($category) {
                        $categoryIds[] = $category->id;
                    }
                }

                $product = Product::create([
                    'vendor_id' => $vendor->id,
                    'name' => $productData['name'],
                    'slug' => Str::slug($productData['name']) . '-' . uniqid(),
                    'description' => $productData['description'],
                    'base_price' => $productData['base_price'],
                    'sale_price' => $productData['sale_price'] ?? null,
                    'sku' => $productData['sku'],
                    'stock_quantity' => $productData['stock_quantity'],
                    'manage_stock' => true,
                    'is_active' => true,
                    'is_featured' => (bool)rand(0, 1),
                    'brand' => $productData['brand'],
                    'currency' => 'USD',
                ]);

                // Attach categories
                $product->categories()->attach($categoryIds);

                // Create variations for some products
                if ($product->name === 'Men\'s Classic Fit Suit' || $product->name === 'Women\'s Summer Dress') {
                    $this->createSizeVariations($product);
                }

                if ($product->name === 'Running Shoes') {
                    $this->createSizeColorVariations($product);
                }

                $this->command->info("Product created: {$product->name}");
            }
        }
    }

    private function createSizeVariations($product): void
    {
        $sizes = ['S', 'M', 'L', 'XL', 'XXL'];
        
        foreach ($sizes as $size) {
            ProductVariation::create([
                'product_id' => $product->id,
                'sku' => $product->sku . '-' . $size,
                'price' => $product->base_price,
                'stock_quantity' => rand(5, 20),
                'manage_stock' => true,
                'is_active' => true,
            ]);
        }
    }

    private function createSizeColorVariations($product): void
    {
        $sizes = ['7', '8', '9', '10', '11', '12'];
        $colors = ['Black', 'White', 'Blue', 'Red'];
        
        foreach ($sizes as $size) {
            foreach ($colors as $color) {
                ProductVariation::create([
                    'product_id' => $product->id,
                    'sku' => $product->sku . '-' . $size . '-' . $color,
                    'price' => $product->base_price,
                    'stock_quantity' => rand(3, 10),
                    'manage_stock' => true,
                    'is_active' => true,
                ]);
            }
        }
    }
}