<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Category;
use Illuminate\Support\Str;

class CategorySeeder extends Seeder
{
    public function run(): void
    {
        $categories = [
            // Electronics
            [
                'name' => 'Electronics',
                'description' => 'Latest electronic gadgets and devices',
                'children' => [
                    ['name' => 'Smartphones', 'description' => 'Latest smartphones and accessories'],
                    ['name' => 'Laptops', 'description' => 'Laptops for work and gaming'],
                    ['name' => 'Tablets', 'description' => 'Tablets and e-readers'],
                    ['name' => 'Headphones', 'description' => 'Wireless and wired headphones'],
                    ['name' => 'Cameras', 'description' => 'Digital cameras and accessories'],
                    ['name' => 'Smart Watches', 'description' => 'Wearable technology'],
                ]
            ],
            // Fashion
            [
                'name' => 'Fashion',
                'description' => 'Trendy clothing and accessories',
                'children' => [
                    ['name' => "Men's Clothing", 'description' => 'Shirts, pants, suits for men'],
                    ['name' => "Women's Clothing", 'description' => 'Dresses, tops, skirts for women'],
                    ['name' => "Kids' Fashion", 'description' => 'Clothing for children'],
                    ['name' => 'Shoes', 'description' => 'Footwear for all occasions'],
                    ['name' => 'Accessories', 'description' => 'Bags, belts, jewelry'],
                    ['name' => 'Sportswear', 'description' => 'Athletic and active wear'],
                ]
            ],
            // Home & Living
            [
                'name' => 'Home & Living',
                'description' => 'Furniture and home decor',
                'children' => [
                    ['name' => 'Furniture', 'description' => 'Sofas, beds, tables'],
                    ['name' => 'Home Decor', 'description' => 'Decor items and accessories'],
                    ['name' => 'Kitchen', 'description' => 'Kitchen appliances and utensils'],
                    ['name' => 'Bedding', 'description' => 'Sheets, blankets, pillows'],
                    ['name' => 'Bath', 'description' => 'Towels and bathroom accessories'],
                    ['name' => 'Storage', 'description' => 'Organization and storage solutions'],
                ]
            ],
            // Sports & Outdoors
            [
                'name' => 'Sports & Outdoors',
                'description' => 'Sports equipment and outdoor gear',
                'children' => [
                    ['name' => 'Exercise Equipment', 'description' => 'Fitness and gym equipment'],
                    ['name' => 'Camping Gear', 'description' => 'Tents, sleeping bags, camping accessories'],
                    ['name' => 'Cycling', 'description' => 'Bikes and cycling accessories'],
                    ['name' => 'Fishing', 'description' => 'Fishing rods, reels, and tackle'],
                    ['name' => 'Team Sports', 'description' => 'Equipment for team sports'],
                    ['name' => 'Yoga', 'description' => 'Yoga mats and accessories'],
                ]
            ],
            // Books & Media
            [
                'name' => 'Books & Media',
                'description' => 'Books, movies, and music',
                'children' => [
                    ['name' => 'Fiction', 'description' => 'Novels and fiction books'],
                    ['name' => 'Non-Fiction', 'description' => 'Educational and informational books'],
                    ['name' => 'Children\'s Books', 'description' => 'Books for children'],
                    ['name' => 'Movies', 'description' => 'DVDs and Blu-rays'],
                    ['name' => 'Music', 'description' => 'CDs and vinyl records'],
                    ['name' => 'Magazines', 'description' => 'Magazine subscriptions'],
                ]
            ],
            // Beauty & Health
            [
                'name' => 'Beauty & Health',
                'description' => 'Beauty products and health essentials',
                'children' => [
                    ['name' => 'Skincare', 'description' => 'Facial and body care'],
                    ['name' => 'Makeup', 'description' => 'Cosmetics and makeup products'],
                    ['name' => 'Hair Care', 'description' => 'Shampoos, conditioners, styling'],
                    ['name' => 'Fragrance', 'description' => 'Perfumes and colognes'],
                    ['name' => 'Personal Care', 'description' => 'Personal hygiene products'],
                    ['name' => 'Vitamins', 'description' => 'Supplements and vitamins'],
                ]
            ],
            // Toys & Games
            [
                'name' => 'Toys & Games',
                'description' => 'Fun for all ages',
                'children' => [
                    ['name' => 'Action Figures', 'description' => 'Collectible figures and toys'],
                    ['name' => 'Board Games', 'description' => 'Family board games'],
                    ['name' => 'Puzzles', 'description' => 'Jigsaw puzzles and brain teasers'],
                    ['name' => 'Educational Toys', 'description' => 'Learning through play'],
                    ['name' => 'Outdoor Play', 'description' => 'Outdoor toys and games'],
                    ['name' => 'Video Games', 'description' => 'Console and PC games'],
                ]
            ],
            // Automotive
            [
                'name' => 'Automotive',
                'description' => 'Car parts and accessories',
                'children' => [
                    ['name' => 'Car Parts', 'description' => 'Replacement parts and components'],
                    ['name' => 'Car Accessories', 'description' => 'Interior and exterior accessories'],
                    ['name' => 'Car Care', 'description' => 'Cleaning and maintenance products'],
                    ['name' => 'Tools', 'description' => 'Automotive tools and equipment'],
                    ['name' => 'Motorcycle', 'description' => 'Motorcycle parts and gear'],
                ]
            ],
            // Pet Supplies
            [
                'name' => 'Pet Supplies',
                'description' => 'Everything for your pets',
                'children' => [
                    ['name' => 'Dog Supplies', 'description' => 'Food, toys, and accessories for dogs'],
                    ['name' => 'Cat Supplies', 'description' => 'Food, toys, and accessories for cats'],
                    ['name' => 'Fish Supplies', 'description' => 'Aquariums and fish care'],
                    ['name' => 'Bird Supplies', 'description' => 'Cages, food, and toys for birds'],
                    ['name' => 'Small Animals', 'description' => 'Supplies for hamsters, rabbits, etc.'],
                ]
            ],
            // Food & Beverages
            [
                'name' => 'Food & Beverages',
                'description' => 'Gourmet food and drinks',
                'children' => [
                    ['name' => 'Snacks', 'description' => 'Chips, cookies, and snack foods'],
                    ['name' => 'Beverages', 'description' => 'Sodas, juices, and drinks'],
                    ['name' => 'Coffee & Tea', 'description' => 'Coffee beans, teas, and accessories'],
                    ['name' => 'Organic Foods', 'description' => 'Organic and natural foods'],
                    ['name' => 'Gourmet Gifts', 'description' => 'Gourmet food gift sets'],
                ]
            ],
        ];

        foreach ($categories as $categoryData) {
            $parent = Category::create([
                'name' => $categoryData['name'],
                'slug' => Str::slug($categoryData['name']),
                'description' => $categoryData['description'],
                'is_active' => true,
                'catalog_position' => Category::count(),
            ]);

            foreach ($categoryData['children'] as $childData) {
                Category::create([
                    'name' => $childData['name'],
                    'slug' => Str::slug($childData['name']),
                    'description' => $childData['description'],
                    'parent_id' => $parent->id,
                    'is_active' => true,
                    'catalog_position' => Category::count(),
                ]);
            }
        }

        $this->command->info('Categories seeded successfully!');
    }
}