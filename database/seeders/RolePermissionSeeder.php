<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Spatie\Permission\Models\Role;
use Spatie\Permission\Models\Permission;
use App\Models\User;
use App\Models\CustomerProfile;
use App\Models\CustomerSetting;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Config;

class RolePermissionSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Reset cached roles and permissions
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        // Set default guard to API for this seeder
        Config::set('auth.defaults.guard', 'api');
        
        // Create permissions for API guard
        $permissions = [
            // User management permissions
            'view users',
            'create users',
            'edit users',
            'delete users',
            'manage vendors',
            
            // Product permissions
            'view products',
            'create products',
            'edit products',
            'delete products',
            'manage all products',
            'view own products',
            'manage own products',
            
            // Category permissions
            'view categories',
            'create categories',
            'edit categories',
            'delete categories',
            
            // Order permissions
            'view orders',
            'create orders',
            'edit orders',
            'cancel orders',
            'manage all orders',
            'view own orders',
            'manage own orders',
            
            // Dashboard permissions
            'view dashboard',
            'access admin panel',
            
            // Report permissions
            'view reports',
            'generate reports',
            
            // Settings permissions
            'manage system',
            'manage settings',
            
            // Support ticket permissions
            'view tickets',
            'create tickets',
            'manage tickets',
            'assign tickets',
            'view all tickets',
            'update ticket status',
            
            // Wishlist permissions
            'manage wishlist',
            
            // Review permissions
            'write reviews',
            'moderate reviews',
            
            // Payment permissions
            'process payments',
            'view transactions',
            'refund orders',
            
            // Content management
            'manage pages',
            'manage sections',
            'manage fields',
            
            // Shipping permissions
            'manage shipping',
            'view shipping rates',
            
            // Tax permissions
            'manage taxes',
            
            // Coupon permissions
            'manage coupons',
            'apply coupons',
            
            // Analytics permissions
            'view analytics',
            'export data',
            
            // Vendor specific
            'manage inventory',
            'manage pricing',
            'view sales',
            'manage vendor profile',
        ];

        // Create permissions for API guard
        foreach ($permissions as $permission) {
            Permission::firstOrCreate([
                'name' => $permission,
                'guard_name' => 'api'
            ]);
        }

        // Create roles for API guard
        $userRole = Role::firstOrCreate([
            'name' => 'user',
            'guard_name' => 'api'
        ]);

        $vendorRole = Role::firstOrCreate([
            'name' => 'vendor',
            'guard_name' => 'api'
        ]);

        $adminRole = Role::firstOrCreate([
            'name' => 'admin',
            'guard_name' => 'api'
        ]);

        // Also create roles for web guard (for web interface if needed)
        Role::firstOrCreate([
            'name' => 'user',
            'guard_name' => 'web'
        ]);
        
        Role::firstOrCreate([
            'name' => 'vendor',
            'guard_name' => 'web'
        ]);
        
        Role::firstOrCreate([
            'name' => 'admin',
            'guard_name' => 'web'
        ]);

        // Assign permissions to user role (Customer)
        $userRole->syncPermissions([
            'view products',
            'view categories',
            'create orders',
            'view orders',
            'view own orders',
            'cancel orders',
            'manage wishlist',
            'write reviews',
            'create tickets',
            'view tickets',
            'apply coupons',
            'view shipping rates',
        ]);

        // Assign permissions to vendor role
        $vendorRole->syncPermissions([
            'view dashboard',
            'view own products',
            'manage own products',
            'view own orders',
            'manage own orders',
            'view categories',
            'view products',
            'manage inventory',
            'manage pricing',
            'view sales',
            'manage vendor profile',
            'create tickets',
            'view tickets',
            'view shipping rates',
        ]);

        // Assign permissions to admin role
        $adminRole->syncPermissions([
            'access admin panel',
            'manage system',
            'view dashboard',
            'view reports',
            'generate reports',
            'view analytics',
            'export data',
            
            // User management
            'view users',
            'create users',
            'edit users',
            'delete users',
            'manage vendors',
            
            // Product management
            'view products',
            'create products',
            'edit products',
            'delete products',
            'manage all products',
            
            // Category management
            'view categories',
            'create categories',
            'edit categories',
            'delete categories',
            
            // Order management
            'view orders',
            'edit orders',
            'cancel orders',
            'manage all orders',
            'refund orders',
            'process payments',
            'view transactions',
            
            // Support tickets
            'view all tickets',
            'manage tickets',
            'assign tickets',
            'update ticket status',
            
            // Reviews
            'moderate reviews',
            
            // Settings
            'manage settings',
            'manage shipping',
            'manage taxes',
            'manage coupons',
            
            // Content management
            'manage pages',
            'manage sections',
            'manage fields',
        ]);

        // Create admin users
        $this->createAdminUsers();
        
        // Create vendor users
        $this->createVendorUsers();
        
        // Create customer users
        $this->createCustomerUsers();
        
        $this->command->info('Roles and permissions seeded successfully!');
    }

    /**
     * Create admin users
     */
    private function createAdminUsers(): void
    {
        // Check if users already exist to avoid duplicates
        if (!User::where('email', 'superadmin@example.com')->exists()) {
            // Super Admin
            $superAdmin = User::create([
                'name' => 'Super Admin',
                'email' => 'superadmin@example.com',
                'password' => Hash::make('password'),
                'email_verified_at' => now(),
            ]);
            $superAdmin->assignRole('admin');
            $this->command->info('Super Admin created');
        }

        if (!User::where('email', 'content@example.com')->exists()) {
            // Content Manager
            $contentManager = User::create([
                'name' => 'Content Manager',
                'email' => 'content@example.com',
                'password' => Hash::make('password'),
                'email_verified_at' => now(),
            ]);
            $contentManager->assignRole('admin');
            $this->command->info('Content Manager created');
        }

        if (!User::where('email', 'orders@example.com')->exists()) {
            // Order Manager
            $orderManager = User::create([
                'name' => 'Order Manager',
                'email' => 'orders@example.com',
                'password' => Hash::make('password'),
                'email_verified_at' => now(),
            ]);
            $orderManager->assignRole('admin');
            $this->command->info('Order Manager created');
        }
    }

    /**
     * Create vendor users
     */
    private function createVendorUsers(): void
    {
        $vendors = [
            [
                'name' => 'Tech Gadgets Store',
                'email' => 'vendor1@example.com',
            ],
            [
                'name' => 'Fashion Hub',
                'email' => 'vendor2@example.com',
            ],
            [
                'name' => 'Home & Living',
                'email' => 'vendor3@example.com',
            ],
            [
                'name' => 'Sports Equipment',
                'email' => 'vendor4@example.com',
            ],
            [
                'name' => 'Books & Media',
                'email' => 'vendor5@example.com',
            ],
        ];

        foreach ($vendors as $vendorData) {
            if (!User::where('email', $vendorData['email'])->exists()) {
                $user = User::create([
                    'name' => $vendorData['name'],
                    'email' => $vendorData['email'],
                    'password' => Hash::make('password'),
                    'email_verified_at' => now(),
                ]);
                $user->assignRole('vendor');
                $this->command->info("Vendor created: {$vendorData['name']}");
            }
        }
    }

    /**
     * Create customer users
     */
    private function createCustomerUsers(): void
    {
        $customers = [
            [
                'name' => 'John Smith',
                'email' => 'customer1@example.com',
                'phone' => '+1234567801',
            ],
            [
                'name' => 'Sarah Johnson',
                'email' => 'customer2@example.com',
                'phone' => '+1234567802',
            ],
            [
                'name' => 'Michael Brown',
                'email' => 'customer3@example.com',
                'phone' => '+1234567803',
            ],
            [
                'name' => 'Emily Davis',
                'email' => 'customer4@example.com',
                'phone' => '+1234567804',
            ],
            [
                'name' => 'David Wilson',
                'email' => 'customer5@example.com',
                'phone' => '+1234567805',
            ],
        ];

        foreach ($customers as $customerData) {
            if (!User::where('email', $customerData['email'])->exists()) {
                $user = User::create([
                    'name' => $customerData['name'],
                    'email' => $customerData['email'],
                    'password' => Hash::make('password'),
                    'email_verified_at' => now(),
                ]);
                $user->assignRole('user');

                // Create customer profile if the table exists
                if ($this->checkIfTableExists('customer_profiles')) {
                    CustomerProfile::create([
                        'user_id' => $user->id,
                        'phone' => $customerData['phone'],
                        'country' => 'USA',
                        'city' => 'New York',
                        'language' => 'en',
                        'timezone' => 'UTC',
                        'loyalty_tier' => $this->getRandomLoyaltyTier(),
                        'loyalty_points' => rand(0, 1000),
                    ]);
                }

                // Create customer settings if the table exists
                if ($this->checkIfTableExists('customer_settings')) {
                    CustomerSetting::create([
                        'user_id' => $user->id,
                        'marketing_emails' => (bool)rand(0, 1),
                        'marketing_sms' => (bool)rand(0, 1),
                        'push_notifications' => (bool)rand(0, 1),
                        'newsletter_subscribed' => (bool)rand(0, 1),
                    ]);
                }
                
                $this->command->info("Customer created: {$customerData['name']}");
            }
        }
    }

    /**
     * Check if a table exists
     */
    private function checkIfTableExists($tableName): bool
    {
        try {
            return \Schema::hasTable($tableName);
        } catch (\Exception $e) {
            return false;
        }
    }

    /**
     * Get random loyalty tier
     */
    private function getRandomLoyaltyTier(): string
    {
        $tiers = ['bronze', 'silver', 'gold', 'platinum'];
        return $tiers[array_rand($tiers)];
    }
}