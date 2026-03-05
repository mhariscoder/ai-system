<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Setting;

class SettingsSeeder extends Seeder
{
    public function run(): void
    {
        $settings = [
            // General settings
            [
                'key' => 'site_name',
                'value' => json_encode('E-Commerce Platform'),
                'group' => 'general',
            ],
            [
                'key' => 'site_description',
                'value' => json_encode('Multi-vendor e-commerce platform'),
                'group' => 'general',
            ],
            [
                'key' => 'site_keywords',
                'value' => json_encode('ecommerce, shop, online store, shopping'),
                'group' => 'general',
            ],
            [
                'key' => 'site_logo',
                'value' => json_encode('/storage/logo.png'),
                'group' => 'general',
            ],
            [
                'key' => 'site_favicon',
                'value' => json_encode('/storage/favicon.ico'),
                'group' => 'general',
            ],
            [
                'key' => 'contact_email',
                'value' => json_encode('contact@example.com'),
                'group' => 'general',
            ],
            [
                'key' => 'contact_phone',
                'value' => json_encode('+1-800-123-4567'),
                'group' => 'general',
            ],
            [
                'key' => 'contact_address',
                'value' => json_encode('123 Business Ave, Suite 100, New York, NY 10001'),
                'group' => 'general',
            ],

            // Payment settings
            [
                'key' => 'currency',
                'value' => json_encode('USD'),
                'group' => 'payment',
            ],
            [
                'key' => 'currency_symbol',
                'value' => json_encode('$'),
                'group' => 'payment',
            ],
            [
                'key' => 'payment_methods',
                'value' => json_encode(['stripe', 'paypal']),
                'group' => 'payment',
            ],
            [
                'key' => 'stripe_public_key',
                'value' => json_encode('pk_test_xxxxxxxxxxxxxx'),
                'group' => 'payment',
            ],
            [
                'key' => 'paypal_client_id',
                'value' => json_encode('xxxxxxxxxxxxxx'),
                'group' => 'payment',
            ],

            // Shipping settings
            [
                'key' => 'free_shipping_threshold',
                'value' => json_encode(100.00),
                'group' => 'shipping',
            ],
            [
                'key' => 'flat_rate_shipping',
                'value' => json_encode(10.00),
                'group' => 'shipping',
            ],
            [
                'key' => 'domestic_shipping_zones',
                'value' => json_encode(['US', 'CA']),
                'group' => 'shipping',
            ],
            [
                'key' => 'international_shipping',
                'value' => json_encode(true),
                'group' => 'shipping',
            ],

            // Tax settings
            [
                'key' => 'tax_rate',
                'value' => json_encode(10.00),
                'group' => 'tax',
            ],
            [
                'key' => 'tax_inclusive_pricing',
                'value' => json_encode(false),
                'group' => 'tax',
            ],
            [
                'key' => 'tax_shipping',
                'value' => json_encode(true),
                'group' => 'tax',
            ],

            // Email settings
            [
                'key' => 'order_confirmation_email',
                'value' => json_encode(true),
                'group' => 'email',
            ],
            [
                'key' => 'welcome_email',
                'value' => json_encode(true),
                'group' => 'email',
            ],
            [
                'key' => 'abandoned_cart_email',
                'value' => json_encode(true),
                'group' => 'email',
            ],
            [
                'key' => 'newsletter_enabled',
                'value' => json_encode(true),
                'group' => 'email',
            ],

            // Social media
            [
                'key' => 'facebook_url',
                'value' => json_encode('https://facebook.com/yourstore'),
                'group' => 'social',
            ],
            [
                'key' => 'twitter_url',
                'value' => json_encode('https://twitter.com/yourstore'),
                'group' => 'social',
            ],
            [
                'key' => 'instagram_url',
                'value' => json_encode('https://instagram.com/yourstore'),
                'group' => 'social',
            ],
            [
                'key' => 'youtube_url',
                'value' => json_encode('https://youtube.com/yourstore'),
                'group' => 'social',
            ],

            // SEO settings
            [
                'key' => 'google_analytics_id',
                'value' => json_encode('UA-XXXXXXXXX-X'),
                'group' => 'seo',
            ],
            [
                'key' => 'google_tag_manager_id',
                'value' => json_encode('GTM-XXXXXX'),
                'group' => 'seo',
            ],
            [
                'key' => 'facebook_pixel_id',
                'value' => json_encode('XXXXXXXXXXXXXXX'),
                'group' => 'seo',
            ],
            [
                'key' => 'robots_txt',
                'value' => json_encode("User-agent: *\nAllow: /\nDisallow: /admin\nDisallow: /cart\nSitemap: https://example.com/sitemap.xml"),
                'group' => 'seo',
            ],

            // Order settings
            [
                'key' => 'auto_cancel_unpaid_orders',
                'value' => json_encode(true),
                'group' => 'order',
            ],
            [
                'key' => 'unpaid_order_timeout_hours',
                'value' => json_encode(24),
                'group' => 'order',
            ],
            [
                'key' => 'auto_complete_orders_days',
                'value' => json_encode(7),
                'group' => 'order',
            ],

            // Review settings
            [
                'key' => 'reviews_enabled',
                'value' => json_encode(true),
                'group' => 'review',
            ],
            [
                'key' => 'auto_approve_reviews',
                'value' => json_encode(false),
                'group' => 'review',
            ],

            // Security settings
            [
                'key' => 'max_login_attempts',
                'value' => json_encode(5),
                'group' => 'security',
            ],
            [
                'key' => 'lockout_time_minutes',
                'value' => json_encode(30),
                'group' => 'security',
            ],
            [
                'key' => 'two_factor_auth',
                'value' => json_encode(false),
                'group' => 'security',
            ],

            // Maintenance mode
            [
                'key' => 'maintenance_mode',
                'value' => json_encode(false),
                'group' => 'system',
            ],
            [
                'key' => 'maintenance_message',
                'value' => json_encode('Site is under maintenance. Please check back later.'),
                'group' => 'system',
            ],

            // Loyalty program
            [
                'key' => 'loyalty_program_enabled',
                'value' => json_encode(true),
                'group' => 'loyalty',
            ],
            [
                'key' => 'points_per_dollar',
                'value' => json_encode(10),
                'group' => 'loyalty',
            ],
            [
                'key' => 'dollar_per_points',
                'value' => json_encode(100),
                'group' => 'loyalty',
            ],

            // Affiliate settings
            [
                'key' => 'affiliate_program_enabled',
                'value' => json_encode(true),
                'group' => 'affiliate',
            ],
            [
                'key' => 'affiliate_commission_rate',
                'value' => json_encode(10),
                'group' => 'affiliate',
            ],
            [
                'key' => 'affiliate_cookie_days',
                'value' => json_encode(30),
                'group' => 'affiliate',
            ],
        ];

        foreach ($settings as $setting) {
            Setting::updateOrCreate(
                ['key' => $setting['key']],
                [
                    'value' => $setting['value'],
                    'group' => $setting['group'],
                ]
            );
        }

        $this->command->info('Settings seeded successfully!');
    }
}