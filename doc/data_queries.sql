-- =====================================================
-- INSERT 10 USERS WITH DIVERSE PROFILES (CORRECTED)
-- =====================================================

-- First, insert users (using bcrypt hash for 'password123')
INSERT INTO `users` (`name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
('John Smith', 'john.smith@email.com', NOW(), '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, DATE_SUB(NOW(), INTERVAL 365 DAY), NOW()),
('Sarah Johnson', 'sarah.j@email.com', NOW(), '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, DATE_SUB(NOW(), INTERVAL 180 DAY), NOW()),
('Michael Brown', 'michael.b@email.com', NOW(), '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
('Emily Davis', 'emily.d@email.com', NOW(), '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),
('David Wilson', 'david.w@email.com', NOW(), '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, DATE_SUB(NOW(), INTERVAL 45 DAY), NOW()),
('Jessica Martinez', 'jessica.m@email.com', NOW(), '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
('Robert Taylor', 'robert.t@email.com', NULL, '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
('Lisa Anderson', 'lisa.a@email.com', NOW(), '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
('James Thomas', 'james.t@email.com', NOW(), '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
('Maria Garcia', 'maria.g@email.com', NOW(), '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', NULL, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW());

-- =====================================================
-- INSERT CUSTOMER PROFILES (CORRECTED - removed trailing apostrophe)
-- =====================================================
INSERT INTO `customer_profiles` (
    `user_id`, `phone`, `birth_date`, `gender`, `country`, `city`, 
    `address`, `postal_code`, `timezone`, `language`, `avatar`, 
    `loyalty_tier`, `loyalty_points`, `acquisition_channel`, 
    `acquisition_campaign`, `referral_code`, `referred_by`, 
    `created_at`, `updated_at`
) VALUES
-- User 1: John Smith (Platinum, loyal customer)
(
    1, '+1-212-555-0101', '1985-03-15', 'male', 'USA', 'New York',
    '123 Broadway Ave, Apt 4B', '10001', 'America/New_York', 'en', 'avatar1.jpg',
    'platinum', 12500, 'organic_search', 'google_brand', 'JOHNSMITH2023', NULL,
    NOW(), NOW()
),

-- User 2: Sarah Johnson (Gold, regular shopper)
(
    2, '+1-310-555-0202', '1990-07-22', 'female', 'USA', 'Los Angeles',
    '456 Sunset Blvd, Suite 789', '90001', 'America/Los_Angeles', 'en', 'avatar2.jpg',
    'gold', 7500, 'social_media', 'instagram_campaign', 'SARAHJ2023', 1,
    NOW(), NOW()
),

-- User 3: Michael Brown (Silver, medium engagement)
(
    3, '+44-20-7946-0138', '1988-11-08', 'male', 'UK', 'London',
    '789 Oxford Street', 'W1D 1BS', 'Europe/London', 'en', 'avatar3.jpg',
    'silver', 3500, 'referral', 'friend_referral', 'MICHAELB2023', 1,
    NOW(), NOW()
),

-- User 4: Emily Davis (Bronze, new but active)
(
    4, '+1-416-555-0303', '1992-09-30', 'female', 'Canada', 'Toronto',
    '321 Queen Street West', 'M5V 2A4', 'America/Toronto', 'en', 'avatar4.jpg',
    'bronze', 1200, 'email', 'newsletter_signup', 'EMILYD2023', 2,
    NOW(), NOW()
),

-- User 5: David Wilson (AT-RISK - hasn't purchased in 60+ days)
(
    5, '+1-305-555-0404', '1983-12-10', 'male', 'USA', 'Miami',
    '567 Collins Avenue', '33139', 'America/New_York', 'en', 'avatar5.jpg',
    'silver', 2800, 'paid_search', 'facebook_retargeting', 'DAVIDW2023', NULL,
    DATE_SUB(NOW(), INTERVAL 180 DAY), NOW()
),

-- User 6: Jessica Martinez (New, high potential)
(
    6, '+52-55-1234-5678', '1995-05-18', 'female', 'Mexico', 'Mexico City',
    '890 Reforma Avenue', '06500', 'America/Mexico_City', 'es', 'avatar6.jpg',
    'bronze', 500, 'social_media', 'tiktok_campaign', 'JESSICAM2023', 3,
    NOW(), NOW()
),

-- User 7: Robert Taylor (CRITICAL - very high churn risk)
(
    7, '+1-617-555-0505', '1979-08-25', 'male', 'USA', 'Boston',
    '432 Beacon Street', '02115', 'America/New_York', 'en', 'avatar7.jpg',
    'bronze', 800, 'direct', NULL, 'ROBERTT2023', NULL,
    DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()
),

-- User 8: Lisa Anderson (Gold, frequent shopper)
(
    8, '+1-206-555-0606', '1987-04-12', 'female', 'USA', 'Seattle',
    '753 Pike Street', '98101', 'America/Los_Angeles', 'en', 'avatar8.jpg',
    'gold', 8900, 'organic_search', NULL, 'LISAA2023', 1,
    NOW(), NOW()
),

-- User 9: James Thomas (Silver, consistent buyer)
(
    9, '+1-312-555-0707', '1991-11-03', 'male', 'USA', 'Chicago',
    '246 Michigan Avenue', '60601', 'America/Chicago', 'en', 'avatar9.jpg',
    'silver', 4200, 'email', 'welcome_series', 'JAMEST2023', 4,
    NOW(), NOW()
),

-- User 10: Maria Garcia (AT-RISK - dropped engagement)
(
    10, '+34-91-123-4567', '1984-06-28', 'female', 'Spain', 'Madrid',
    '135 Gran Via', '28013', 'Europe/Madrid', 'es', 'avatar10.jpg',
    'bronze', 950, 'social_media', 'facebook_ads', 'MARIAG2023', 6,
    DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()
);

-- =====================================================
-- INSERT CUSTOMER SETTINGS (Preferences) - CORRECTED JSON SYNTAX
-- =====================================================
INSERT INTO `customer_settings` (
    `user_id`, `marketing_emails`, `marketing_sms`, `push_notifications`,
    `notification_frequency`, `preferred_categories`, `preferred_brands`,
    `price_range_min`, `price_range_max`, `preferred_contact_time`,
    `dark_mode`, `newsletter_subscribed`, `created_at`, `updated_at`
) VALUES
-- User 1: John Smith - Premium shopper
(
    1, TRUE, FALSE, TRUE, 'instant',
    '[1, 3, 5]', '["Nike", "Apple", "Sony"]',
    100.00, 500.00, '19:00:00', TRUE, TRUE,
    NOW(), NOW()
),

-- User 2: Sarah Johnson - Fashion enthusiast
(
    2, TRUE, TRUE, TRUE, 'daily',
    '[2, 4, 7]', '["Zara", "H&M", "Gucci"]',
    50.00, 300.00, '12:00:00', FALSE, TRUE,
    NOW(), NOW()
),

-- User 3: Michael Brown - Tech buyer
(
    3, TRUE, FALSE, TRUE, 'weekly',
    '[1, 5, 8]', '["Samsung", "Dell", "Bose"]',
    200.00, 1000.00, '20:30:00', TRUE, TRUE,
    NOW(), NOW()
),

-- User 4: Emily Davis - Budget conscious
(
    4, TRUE, FALSE, TRUE, 'instant',
    '[3, 6, 9]', '["Adidas", "Puma", "Uniqlo"]',
    20.00, 150.00, '18:00:00', FALSE, TRUE,
    NOW(), NOW()
),


(
    5, TRUE, FALSE, FALSE, 'weekly',
    '[2, 4, 7]', '["Levi\'s", "Gap", "Old Navy"]',
    30.00, 200.00, '14:00:00', FALSE, TRUE,
    DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY)
),

-- User 6: Jessica Martinez - Mobile first
(
    6, TRUE, TRUE, TRUE, 'instant',
    '[4, 6, 10]', '["Shein", "Zara", "Bershka"]',
    15.00, 100.00, '21:00:00', TRUE, TRUE,
    NOW(), NOW()
),

-- User 7: Robert Taylor (CRITICAL) - Has unsubscribed from emails
(
    7, FALSE, FALSE, FALSE, 'weekly',
    '[1, 8, 11]', '["Microsoft", "LG", "HP"]',
    100.00, 800.00, '09:00:00', FALSE, FALSE,
    DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 45 DAY)
),

-- User 8: Lisa Anderson - Premium beauty products
(
    8, TRUE, TRUE, TRUE, 'daily',
    '[12, 13, 14]', '["Sephora", "MAC", "Estee Lauder"]',
    50.00, 400.00, '10:00:00', TRUE, TRUE,
    NOW(), NOW()
),

-- User 9: James Thomas - Sports enthusiast
(
    9, TRUE, FALSE, TRUE, 'instant',
    '[15, 16, 17]', '["Nike", "Under Armour", "The North Face"]',
    40.00, 250.00, '17:30:00', FALSE, TRUE,
    NOW(), NOW()
),

-- User 10: Maria Garcia (AT-RISK) - Used to engage but stopped
(
    10, TRUE, FALSE, FALSE, 'weekly',
    '[18, 19, 20]', '["Mango", "Pull&Bear", "Stradivarius"]',
    25.00, 120.00, '16:00:00', FALSE, TRUE,
    DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY)
);

-- =====================================================
-- UPDATE REFERRAL RELATIONSHIPS (Now that all users exist)
-- =====================================================
UPDATE `customer_profiles` SET `referred_by` = 1 WHERE `user_id` = 2;
UPDATE `customer_profiles` SET `referred_by` = 1 WHERE `user_id` = 3;
UPDATE `customer_profiles` SET `referred_by` = 2 WHERE `user_id` = 4;
UPDATE `customer_profiles` SET `referred_by` = 3 WHERE `user_id` = 6;
UPDATE `customer_profiles` SET `referred_by` = 1 WHERE `user_id` = 8;
UPDATE `customer_profiles` SET `referred_by` = 4 WHERE `user_id` = 9;
UPDATE `customer_profiles` SET `referred_by` = 6 WHERE `user_id` = 10;

-- =====================================================
-- INSERT 10 MAIN CATEGORIES
-- =====================================================
INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `parent_id`, `catalog_position`, `size`, `image_uri`, `is_active`, `platform_id`, `created_at`, `updated_at`) VALUES
(1, 'Electronics', 'electronics', 'Latest gadgets, computers, and electronic devices', NULL, 1, 'full', '/images/categories/electronics.jpg', 1, 1001, NOW(), NOW()),
(2, 'Fashion', 'fashion', 'Trendy clothing, shoes, and accessories for men and women', NULL, 2, 'full', '/images/categories/fashion.jpg', 1, 1002, NOW(), NOW()),
(3, 'Home & Living', 'home-living', 'Furniture, decor, and home improvement items', NULL, 3, 'full', '/images/categories/home-living.jpg', 1, 1003, NOW(), NOW()),
(4, 'Sports & Outdoors', 'sports-outdoors', 'Equipment and gear for sports and outdoor activities', NULL, 4, 'full', '/images/categories/sports.jpg', 1, 1004, NOW(), NOW()),
(5, 'Books & Media', 'books-media', 'Books, e-books, music, and movies', NULL, 5, 'full', '/images/categories/books.jpg', 1, 1005, NOW(), NOW()),
(6, 'Beauty & Health', 'beauty-health', 'Skincare, makeup, and wellness products', NULL, 6, 'full', '/images/categories/beauty.jpg', 1, 1006, NOW(), NOW()),
(7, 'Toys & Games', 'toys-games', 'Toys, board games, and video games for all ages', NULL, 7, 'full', '/images/categories/toys.jpg', 1, 1007, NOW(), NOW()),
(8, 'Automotive', 'automotive', 'Car parts, accessories, and maintenance tools', NULL, 8, 'full', '/images/categories/automotive.jpg', 1, 1008, NOW(), NOW()),
(9, 'Pet Supplies', 'pet-supplies', 'Food, toys, and accessories for your furry friends', NULL, 9, 'full', '/images/categories/pets.jpg', 1, 1009, NOW(), NOW()),
(10, 'Food & Beverages', 'food-beverages', 'Gourmet food, snacks, and drinks', NULL, 10, 'full', '/images/categories/food.jpg', 1, 1010, NOW(), NOW());

-- =====================================================
-- INSERT 100 PRODUCTS (10 per category)
-- =====================================================
INSERT INTO `products` (`id`, `name`, `slug`, `description`, `short_description`, `image`, `base_price`, `sale_price`, `sku`, `stock_quantity`, `brand`, `is_featured`, `currency`, `origin_country`, `created_at`, `updated_at`) VALUES

-- Category: Electronics (IDs 1-10)
(1, 'Smartphone X Pro', 'smartphone-x-pro', 'Latest flagship smartphone with 6.7" OLED display, 5G, and triple camera system', 'Premium smartphone with advanced features', '/images/products/electronics/smartphone-x-pro.jpg', 999.99, 899.99, 'ELEC-001', 50, 'TechBrand', 1, 'USD', 'China', NOW(), NOW()),
(2, 'Ultrabook Laptop', 'ultrabook-laptop', 'Lightweight 14" laptop with Intel i7, 16GB RAM, 512GB SSD', 'Powerful and portable laptop', '/images/products/electronics/ultrabook-laptop.jpg', 1299.99, 1199.99, 'ELEC-002', 30, 'CompuTech', 1, 'USD', 'Taiwan', NOW(), NOW()),
(3, 'Wireless Headphones', 'wireless-headphones', 'Noise-cancelling Bluetooth headphones with 30hr battery', 'Premium wireless audio', '/images/products/electronics/wireless-headphones.jpg', 199.99, 179.99, 'ELEC-003', 100, 'AudioPlus', 0, 'USD', 'China', NOW(), NOW()),
(4, 'Smart Watch Series 5', 'smart-watch-5', 'Fitness tracking, heart rate monitor, GPS, 5-day battery', 'Advanced smartwatch for active lifestyle', '/images/products/electronics/smart-watch-5.jpg', 299.99, 279.99, 'ELEC-004', 75, 'WearTech', 1, 'USD', 'China', NOW(), NOW()),
(5, '4K Tablet Pro', '4k-tablet-pro', '11" 4K display, 8GB RAM, 256GB storage, included stylus', 'Professional tablet for creatives', '/images/products/electronics/4k-tablet-pro.jpg', 599.99, 549.99, 'ELEC-005', 40, 'TabMaster', 0, 'USD', 'China', NOW(), NOW()),
(6, 'Gaming Console', 'gaming-console', 'Next-gen gaming console with 1TB SSD and 4K gaming', 'Ultimate gaming experience', '/images/products/electronics/gaming-console.jpg', 499.99, 479.99, 'ELEC-006', 25, 'GameBox', 1, 'USD', 'Japan', NOW(), NOW()),
(7, 'Wireless Earbuds', 'wireless-earbuds', 'True wireless earbuds with charging case, 24hr battery', 'Compact and powerful', '/images/products/electronics/wireless-earbuds.jpg', 79.99, 69.99, 'ELEC-007', 150, 'AudioPlus', 0, 'USD', 'China', NOW(), NOW()),
(8, 'External SSD 1TB', 'external-ssd-1tb', 'Portable 1TB SSD, USB-C, read speeds up to 1050MB/s', 'Fast and reliable storage', '/images/products/electronics/external-ssd.jpg', 149.99, 129.99, 'ELEC-008', 80, 'DataStore', 0, 'USD', 'Korea', NOW(), NOW()),
(9, 'Mechanical Keyboard', 'mechanical-keyboard', 'RGB mechanical gaming keyboard with Cherry MX switches', 'Premium gaming keyboard', '/images/products/electronics/mechanical-keyboard.jpg', 129.99, 99.99, 'ELEC-009', 60, 'KeyMaster', 0, 'USD', 'China', NOW(), NOW()),
(10, '4K Monitor 27"', '4k-monitor-27', '27" 4K UHD monitor, IPS panel, HDR400', 'Crystal clear display', '/images/products/electronics/4k-monitor-27.jpg', 399.99, 379.99, 'ELEC-010', 35, 'ViewTech', 1, 'USD', 'China', NOW(), NOW()),

-- Category: Fashion (IDs 11-20)
(11, 'Men\'s Classic Denim Jacket', 'mens-denim-jacket', 'Classic blue denim jacket, 100% cotton, regular fit', 'Timeless denim style', '/images/products/fashion/mens-denim-jacket.jpg', 89.99, 79.99, 'FASH-001', 45, 'DenimCo', 1, 'USD', 'Vietnam', NOW(), NOW()),
(12, 'Women\'s Summer Dress', 'womens-summer-dress', 'Floral print maxi dress, lightweight fabric, adjustable straps', 'Perfect for summer days', '/images/products/fashion/womens-summer-dress.jpg', 59.99, 49.99, 'FASH-002', 60, 'StyleNow', 1, 'USD', 'India', NOW(), NOW()),
(13, 'Leather Sneakers', 'leather-sneakers', 'Premium leather sneakers, cushioned insole, white', 'Stylish and comfortable', '/images/products/fashion/leather-sneakers.jpg', 79.99, 69.99, 'FASH-003', 80, 'FootFirst', 0, 'USD', 'Italy', NOW(), NOW()),
(14, 'Wool Winter Coat', 'wool-winter-coat', 'Long wool coat, double-breasted, with belt', 'Elegant winter warmth', '/images/products/fashion/wool-winter-coat.jpg', 199.99, 179.99, 'FASH-004', 30, 'LuxuryWear', 1, 'USD', 'Italy', NOW(), NOW()),
(15, 'Cotton T-Shirt (Pack of 3)', 'cotton-tshirt-pack', 'Premium cotton t-shirts, crew neck, various colors', 'Everyday essentials', '/images/products/fashion/cotton-tshirt-pack.jpg', 29.99, 24.99, 'FASH-005', 200, 'BasicWear', 0, 'USD', 'Bangladesh', NOW(), NOW()),
(16, 'Running Shoes', 'running-shoes', 'Lightweight running shoes with responsive cushioning', 'Performance running footwear', '/images/products/fashion/running-shoes.jpg', 89.99, 79.99, 'FASH-006', 55, 'SportStep', 1, 'USD', 'Vietnam', NOW(), NOW()),
(17, 'Leather Handbag', 'leather-handbag', 'Genuine leather shoulder bag, multiple compartments', 'Sophisticated accessory', '/images/products/fashion/leather-handbag.jpg', 129.99, 109.99, 'FASH-007', 35, 'BagLux', 0, 'USD', 'Italy', NOW(), NOW()),
(18, 'Silk Scarf', 'silk-scarf', '100% silk scarf, hand-rolled edges, floral pattern', 'Elegant accessory', '/images/products/fashion/silk-scarf.jpg', 39.99, 34.99, 'FASH-008', 40, 'LuxeAccessory', 0, 'USD', 'France', NOW(), NOW()),
(19, 'Men\'s Formal Shirt', 'mens-formal-shirt', 'Cotton formal shirt, slim fit, non-iron fabric', 'Perfect for office', '/images/products/fashion/mens-formal-shirt.jpg', 49.99, 44.99, 'FASH-009', 70, 'FormalWear', 0, 'USD', 'Sri Lanka', NOW(), NOW()),
(20, 'Cashmere Sweater', 'cashmere-sweater', '100% cashmere crew neck sweater, ultra-soft', 'Luxurious comfort', '/images/products/fashion/cashmere-sweater.jpg', 149.99, 129.99, 'FASH-010', 25, 'CashmereCo', 1, 'USD', 'Mongolia', NOW(), NOW()),

-- Category: Home & Living (IDs 21-30)
(21, 'Memory Foam Mattress', 'memory-foam-mattress', '10" gel memory foam mattress, queen size, medium firm', 'Restful sleep technology', '/images/products/home/memory-foam-mattress.jpg', 399.99, 349.99, 'HOME-001', 20, 'SleepWell', 1, 'USD', 'USA', NOW(), NOW()),
(22, 'Stainless Steel Cookware Set', 'cookware-set', '10-piece stainless steel cookware set, induction compatible', 'Professional cooking at home', '/images/products/home/cookware-set.jpg', 199.99, 179.99, 'HOME-002', 30, 'KitchenPro', 1, 'USD', 'China', NOW(), NOW()),
(23, 'Cotton Bed Sheet Set', 'bed-sheet-set', '400 thread count Egyptian cotton sheet set, queen', 'Luxurious bedding', '/images/products/home/cotton-bed-sheet.jpg', 79.99, 69.99, 'HOME-003', 50, 'BeddingLux', 0, 'USD', 'Egypt', NOW(), NOW()),
(24, 'Floor Lamp', 'floor-lamp', 'Modern floor lamp with dimmable LED, adjustable arm', 'Perfect reading light', '/images/products/home/floor-lamp.jpg', 89.99, 79.99, 'HOME-004', 40, 'LightWorks', 0, 'USD', 'China', NOW(), NOW()),
(25, 'Dinnerware Set', 'dinnerware-set', '16-piece stoneware dinner set, service for 4', 'Elegant dining', '/images/products/home/dinnerware-set.jpg', 59.99, 49.99, 'HOME-005', 45, 'TableArt', 0, 'USD', 'Portugal', NOW(), NOW()),
(26, 'Coffee Table', 'coffee-table', 'Modern coffee table, tempered glass top, metal legs', 'Contemporary living', '/images/products/home/coffee-table.jpg', 149.99, 129.99, 'HOME-006', 25, 'FurniStyle', 1, 'USD', 'Vietnam', NOW(), NOW()),
(27, 'Bath Towel Set', 'bath-towel-set', '6-piece luxury cotton towel set, quick-dry', 'Spa-like experience', '/images/products/home/bath-towel-set.jpg', 49.99, 39.99, 'HOME-007', 80, 'SoftTouch', 0, 'USD', 'Turkey', NOW(), NOW()),
(28, 'Wall Clock', 'wall-clock', 'Large modern wall clock, silent mechanism', 'Timeless decor', '/images/products/home/wall-clock.jpg', 34.99, 29.99, 'HOME-008', 60, 'TimePiece', 0, 'USD', 'China', NOW(), NOW()),
(29, 'Robot Vacuum', 'robot-vacuum', 'Smart robot vacuum with mapping, app control', 'Effortless cleaning', '/images/products/home/robot-vacuum.jpg', 249.99, 219.99, 'HOME-009', 35, 'CleanBot', 1, 'USD', 'China', NOW(), NOW()),
(30, 'Air Purifier', 'air-purifier', 'HEPA air purifier for rooms up to 300 sq ft, quiet', 'Breathe cleaner air', '/images/products/home/air-purifier.jpg', 179.99, 159.99, 'HOME-010', 28, 'PureAir', 0, 'USD', 'Korea', NOW(), NOW()),

-- Category: Sports & Outdoors (IDs 31-40)
(31, 'Yoga Mat', 'yoga-mat', 'Non-slip exercise mat, 6mm thick, with carrying strap', 'Perfect for yoga practice', '/images/products/sports/yoga-mat.jpg', 29.99, 24.99, 'SPRT-001', 100, 'FlexFit', 1, 'USD', 'India', NOW(), NOW()),
(32, 'Treadmill', 'treadmill', 'Foldable electric treadmill, 12 preset programs', 'Home cardio solution', '/images/products/sports/treadmill.jpg', 599.99, 549.99, 'SPRT-002', 15, 'FitLife', 1, 'USD', 'China', NOW(), NOW()),
(33, 'Dumbbell Set', 'dumbbell-set', '20kg adjustable dumbbell set with storage rack', 'Strength training', '/images/products/sports/dumbbell-set.jpg', 79.99, 69.99, 'SPRT-003', 40, 'IronGrip', 0, 'USD', 'China', NOW(), NOW()),
(34, 'Camping Tent', 'camping-tent', '4-person waterproof tent, easy setup', 'Outdoor adventures', '/images/products/sports/camping-tent.jpg', 149.99, 129.99, 'SPRT-004', 30, 'WildGear', 1, 'USD', 'Vietnam', NOW(), NOW()),
(35, 'Mountain Bike', 'mountain-bike', '21-speed mountain bike, dual suspension, 26" wheels', 'Trail ready', '/images/products/sports/mountain-bike.jpg', 399.99, 349.99, 'SPRT-005', 20, 'TrailBlazer', 1, 'USD', 'Taiwan', NOW(), NOW()),
(36, 'Tennis Racket', 'tennis-racket', 'Carbon fiber tennis racket, lightweight, included cover', 'Pro-level performance', '/images/products/sports/tennis-racket.jpg', 89.99, 79.99, 'SPRT-006', 35, 'AceSports', 0, 'USD', 'China', NOW(), NOW()),
(37, 'Hiking Backpack', 'hiking-backpack', '50L waterproof hiking backpack with rain cover', 'Carry everything', '/images/products/sports/hiking-backpack.jpg', 69.99, 59.99, 'SPRT-007', 45, 'TrailMaster', 0, 'USD', 'Vietnam', NOW(), NOW()),
(38, 'Fitness Tracker', 'fitness-tracker', 'Waterproof fitness band with heart rate monitor', 'Track your progress', '/images/products/sports/fitness-tracker.jpg', 49.99, 39.99, 'SPRT-008', 80, 'FitTrack', 1, 'USD', 'China', NOW(), NOW()),
(39, 'Soccer Ball', 'soccer-ball', 'FIFA-approved size 5 soccer ball, durable', 'Game ready', '/images/products/sports/soccer-ball.jpg', 24.99, 19.99, 'SPRT-009', 120, 'GoalKick', 0, 'USD', 'Pakistan', NOW(), NOW()),
(40, 'Yoga Block Set', 'yoga-block-set', '2-pack cork yoga blocks, non-slip', 'Enhance your practice', '/images/products/sports/yoga-block-set.jpg', 19.99, 14.99, 'SPRT-010', 90, 'FlexFit', 0, 'USD', 'India', NOW(), NOW()),

-- Category: Books & Media (IDs 41-50)
(41, 'The Great Novel', 'great-novel', 'Bestselling fiction novel, 400 pages, hardcover', 'Captivating story', '/images/products/books/great-novel.jpg', 24.99, 19.99, 'BOOK-001', 200, 'Penguin Books', 1, 'USD', 'USA', NOW(), NOW()),
(42, 'Self-Help Guide', 'self-help-guide', 'Transform your life with proven strategies', 'Personal development', '/images/products/books/self-help-guide.jpg', 19.99, 14.99, 'BOOK-002', 150, 'HarperCollins', 0, 'USD', 'UK', NOW(), NOW()),
(43, 'Cookbook', 'cookbook', '200 easy recipes for home cooks', 'Delicious meals', '/images/products/books/cookbook.jpg', 29.99, 24.99, 'BOOK-003', 80, 'FoodPress', 0, 'USD', 'USA', NOW(), NOW()),
(44, 'Children\'s Story Book', 'childrens-book', 'Illustrated storybook for ages 3-7', 'Magical adventures', '/images/products/books/childrens-book.jpg', 14.99, 12.99, 'BOOK-004', 120, 'KidsRead', 1, 'USD', 'Canada', NOW(), NOW()),
(45, 'History of Art', 'history-art', 'Comprehensive guide to art through the ages', 'Art education', '/images/products/books/history-art.jpg', 49.99, 39.99, 'BOOK-005', 40, 'ArtBooks', 0, 'USD', 'Italy', NOW(), NOW()),
(46, 'Science Fiction Trilogy', 'sci-fi-trilogy', '3-book box set, space opera epic', 'Escape reality', '/images/products/books/sci-fi-trilogy.jpg', 39.99, 34.99, 'BOOK-006', 60, 'GalaxyPress', 1, 'USD', 'USA', NOW(), NOW()),
(47, 'Business Strategy', 'business-strategy', 'Modern business strategies for entrepreneurs', 'Grow your business', '/images/products/books/business-strategy.jpg', 34.99, 29.99, 'BOOK-007', 70, 'BizBooks', 0, 'USD', 'UK', NOW(), NOW()),
(48, 'Poetry Collection', 'poetry-collection', 'Anthology of contemporary poetry', 'Beautiful verses', '/images/products/books/poetry-collection.jpg', 16.99, 14.99, 'BOOK-008', 50, 'VersePress', 0, 'USD', 'USA', NOW(), NOW()),
(49, 'Language Learning Guide', 'language-guide', 'Learn Spanish in 30 days, with audio', 'Master a new language', '/images/products/books/language-guide.jpg', 29.99, 24.99, 'BOOK-009', 90, 'LingoPress', 0, 'USD', 'Spain', NOW(), NOW()),
(50, 'Fitness Manual', 'fitness-manual', 'Complete guide to home workouts', 'Get in shape', '/images/products/books/fitness-manual.jpg', 22.99, 19.99, 'BOOK-010', 85, 'FitLife Books', 0, 'USD', 'USA', NOW(), NOW()),

-- Category: Beauty & Health (IDs 51-60)
(51, 'Anti-Aging Cream', 'anti-aging-cream', 'Advanced retinol cream for younger-looking skin', 'Rejuvenate your skin', '/images/products/beauty/anti-aging-cream.jpg', 49.99, 39.99, 'BEAU-001', 60, 'SkinCarePro', 1, 'USD', 'France', NOW(), NOW()),
(52, 'Vitamin C Serum', 'vitamin-c-serum', '20% Vitamin C serum with hyaluronic acid', 'Brighten and hydrate', '/images/products/beauty/vitamin-c-serum.jpg', 34.99, 29.99, 'BEAU-002', 80, 'GlowUp', 1, 'USD', 'Korea', NOW(), NOW()),
(53, 'Makeup Brush Set', 'makeup-brush-set', '12-piece professional makeup brush set', 'Perfect application', '/images/products/beauty/makeup-brush-set.jpg', 29.99, 24.99, 'BEAU-003', 100, 'ProMakeup', 0, 'USD', 'China', NOW(), NOW()),
(54, 'Sunscreen SPF 50', 'sunscreen-spf50', 'Broad spectrum sunscreen, water resistant', 'Protect your skin', '/images/products/beauty/sunscreen.jpg', 19.99, 16.99, 'BEAU-004', 150, 'SunGuard', 0, 'USD', 'USA', NOW(), NOW()),
(55, 'Shampoo & Conditioner Set', 'shampoo-set', 'Sulfate-free shampoo and conditioner, for all hair types', 'Healthy hair', '/images/products/beauty/shampoo-set.jpg', 24.99, 19.99, 'BEAU-005', 90, 'HairHealth', 0, 'USD', 'UK', NOW(), NOW()),
(56, 'Face Moisturizer', 'face-moisturizer', '24-hour hydration face cream, non-greasy', 'Daily moisture', '/images/products/beauty/face-moisturizer.jpg', 22.99, 18.99, 'BEAU-006', 120, 'HydraSkin', 0, 'USD', 'Canada', NOW(), NOW()),
(57, 'Lipstick Set', 'lipstick-set', '5-piece long-lasting lipstick set, various shades', 'Complete your look', '/images/products/beauty/lipstick-set.jpg', 34.99, 29.99, 'BEAU-007', 75, 'ColorPop', 1, 'USD', 'USA', NOW(), NOW()),
(58, 'Nail Polish Collection', 'nail-polish-set', '10 trendy colors, chip-resistant formula', 'Express yourself', '/images/products/beauty/nail-polish-set.jpg', 29.99, 24.99, 'BEAU-008', 60, 'NailArt', 0, 'USD', 'Italy', NOW(), NOW()),
(59, 'Electric Toothbrush', 'electric-toothbrush', 'Rechargeable electric toothbrush with 3 modes', 'Superior cleaning', '/images/products/beauty/electric-toothbrush.jpg', 49.99, 39.99, 'BEAU-009', 70, 'SmileBright', 1, 'USD', 'Germany', NOW(), NOW()),
(60, 'Hair Dryer', 'hair-dryer', 'Ionic hair dryer with diffuser, multiple heat settings', 'Salon quality', '/images/products/beauty/hair-dryer.jpg', 39.99, 34.99, 'BEAU-010', 55, 'StylePro', 0, 'USD', 'China', NOW(), NOW()),

-- Category: Toys & Games (IDs 61-70)
(61, 'LEGO Building Set', 'lego-building-set', '500-piece classic building set, ages 4+', 'Creative fun', '/images/products/toys/lego-set.jpg', 39.99, 34.99, 'TOYS-001', 80, 'BrickWorld', 1, 'USD', 'Denmark', NOW(), NOW()),
(62, 'Board Game', 'board-game', 'Strategy board game for 2-4 players, ages 10+', 'Family game night', '/images/products/toys/board-game.jpg', 29.99, 24.99, 'TOYS-002', 60, 'GameCraft', 0, 'USD', 'USA', NOW(), NOW()),
(63, 'Remote Control Car', 'rc-car', 'Off-road RC car, 30min playtime, 1:16 scale', 'High-speed fun', '/images/products/toys/rc-car.jpg', 49.99, 39.99, 'TOYS-003', 45, 'SpeedZone', 1, 'USD', 'China', NOW(), NOW()),
(64, 'Plush Teddy Bear', 'teddy-bear', '18" soft plush bear, huggable and cute', 'Child\'s best friend', '/images/products/toys/teddy-bear.jpg', 24.99, 19.99, 'TOYS-004', 100, 'SoftToys', 0, 'USD', 'China', NOW(), NOW()),
(65, 'Puzzle 1000 pieces', 'puzzle-1000', '1000-piece jigsaw puzzle, scenic landscape', 'Relaxing challenge', '/images/products/toys/puzzle.jpg', 19.99, 16.99, 'TOYS-005', 70, 'PuzzleFun', 0, 'USD', 'Germany', NOW(), NOW()),
(66, 'Action Figure', 'action-figure', 'Superhero action figure, 12" tall, posable', 'Adventure awaits', '/images/products/toys/action-figure.jpg', 22.99, 18.99, 'TOYS-006', 90, 'HeroWorks', 1, 'USD', 'China', NOW(), NOW()),
(67, 'Doll House', 'doll-house', '2-story wooden dollhouse with furniture', 'Imaginative play', '/images/products/toys/doll-house.jpg', 79.99, 69.99, 'TOYS-007', 25, 'LittleHome', 0, 'USD', 'Vietnam', NOW(), NOW()),
(68, 'Science Kit', 'science-kit', '30+ experiments for young scientists, ages 8+', 'Educational fun', '/images/products/toys/science-kit.jpg', 34.99, 29.99, 'TOYS-008', 50, 'Science4Kids', 1, 'USD', 'USA', NOW(), NOW()),
(69, 'Nerf Blaster', 'nerf-blaster', 'Motorized blaster with 20 darts', 'Active play', '/images/products/toys/nerf-blaster.jpg', 29.99, 24.99, 'TOYS-009', 65, 'BlastZone', 0, 'USD', 'China', NOW(), NOW()),
(70, 'Musical Keyboard', 'musical-keyboard', '37-key keyboard with microphone, for beginners', 'Music maker', '/images/products/toys/musical-keyboard.jpg', 44.99, 39.99, 'TOYS-010', 40, 'KidzMusic', 0, 'USD', 'China', NOW(), NOW()),

-- Category: Automotive (IDs 71-80)
(71, 'Car Battery', 'car-battery', '12V automotive battery, 600 CCA, maintenance-free', 'Reliable power', '/images/products/auto/car-battery.jpg', 129.99, 119.99, 'AUTO-001', 30, 'PowerCell', 1, 'USD', 'USA', NOW(), NOW()),
(72, 'Floor Mats', 'floor-mats', 'All-weather floor mats, custom fit for most vehicles', 'Protect your interior', '/images/products/auto/floor-mats.jpg', 49.99, 39.99, 'AUTO-002', 60, 'AutoGuard', 0, 'USD', 'Mexico', NOW(), NOW()),
(73, 'Car Cover', 'car-cover', 'Waterproof car cover, UV protection, universal fit', 'Protect your investment', '/images/products/auto/car-cover.jpg', 59.99, 49.99, 'AUTO-003', 40, 'CoverCraft', 0, 'USD', 'China', NOW(), NOW()),
(74, 'Oil Filter Set', 'oil-filter-set', '3-pack premium oil filters, compatible with most cars', 'Maintenance essential', '/images/products/auto/oil-filter-set.jpg', 19.99, 16.99, 'AUTO-004', 100, 'FilterPro', 0, 'USD', 'USA', NOW(), NOW()),
(75, 'Jump Starter', 'jump-starter', 'Portable jump starter with air compressor, 1000A peak', 'Emergency power', '/images/products/auto/jump-starter.jpg', 89.99, 79.99, 'AUTO-005', 35, 'StartSafe', 1, 'USD', 'China', NOW(), NOW()),
(76, 'Car Vacuum', 'car-vacuum', '12V portable car vacuum, powerful suction, with attachments', 'Keep it clean', '/images/products/auto/car-vacuum.jpg', 39.99, 34.99, 'AUTO-006', 55, 'CleanRide', 0, 'USD', 'China', NOW(), NOW()),
(77, 'GPS Navigator', 'gps-navigator', '7" GPS with lifetime maps and traffic alerts', 'Never get lost', '/images/products/auto/gps-navigator.jpg', 129.99, 109.99, 'AUTO-007', 25, 'NavTech', 1, 'USD', 'Taiwan', NOW(), NOW()),
(78, 'Seat Covers', 'seat-covers', 'Universal fit seat covers, neoprene, set of 2', 'Comfort and style', '/images/products/auto/seat-covers.jpg', 59.99, 49.99, 'AUTO-008', 45, 'SeatShield', 0, 'USD', 'China', NOW(), NOW()),
(79, 'Dash Cam', 'dash-cam', '1080p dash camera with night vision, loop recording', 'Record your journey', '/images/products/auto/dash-cam.jpg', 79.99, 69.99, 'AUTO-009', 50, 'SafeDrive', 1, 'USD', 'China', NOW(), NOW()),
(80, 'Tire Inflator', 'tire-inflator', 'Portable air compressor with digital pressure gauge', 'Emergency inflation', '/images/products/auto/tire-inflator.jpg', 44.99, 39.99, 'AUTO-010', 60, 'AirFlow', 0, 'USD', 'China', NOW(), NOW()),

-- Category: Pet Supplies (IDs 81-90)
(81, 'Dog Food (15lb)', 'dog-food', 'Premium dry dog food, chicken & rice recipe, 15lb bag', 'Complete nutrition', '/images/products/pets/dog-food.jpg', 39.99, 34.99, 'PET-001', 80, 'PetNutrition', 1, 'USD', 'USA', NOW(), NOW()),
(82, 'Cat Tree', 'cat-tree', 'Multi-level cat tree with scratching posts, 62" tall', 'Feline fun', '/images/products/pets/cat-tree.jpg', 89.99, 79.99, 'PET-002', 30, 'CatHaven', 1, 'USD', 'China', NOW(), NOW()),
(83, 'Dog Leash', 'dog-leash', 'Durable nylon dog leash, 6ft, reflective stitching', 'Walk safely', '/images/products/pets/dog-leash.jpg', 14.99, 12.99, 'PET-003', 150, 'WalkRight', 0, 'USD', 'Vietnam', NOW(), NOW()),
(84, 'Cat Litter Box', 'cat-litter-box', 'Covered litter box with carbon filter, includes scoop', 'Clean solution', '/images/products/pets/cat-litter-box.jpg', 34.99, 29.99, 'PET-004', 50, 'Purrfect', 0, 'USD', 'China', NOW(), NOW()),
(85, 'Dog Bed', 'dog-bed', 'Orthopedic dog bed, memory foam, washable cover', 'Comfortable rest', '/images/products/pets/dog-bed.jpg', 49.99, 39.99, 'PET-005', 45, 'PetComfort', 1, 'USD', 'USA', NOW(), NOW()),
(86, 'Fish Tank', 'fish-tank', '20-gallon glass aquarium with LED lighting', 'Underwater world', '/images/products/pets/fish-tank.jpg', 79.99, 69.99, 'PET-006', 25, 'AquaLife', 0, 'USD', 'China', NOW(), NOW()),
(87, 'Pet Carrier', 'pet-carrier', 'Soft-sided pet carrier, airline approved, multiple sizes', 'Travel in style', '/images/products/pets/pet-carrier.jpg', 39.99, 34.99, 'PET-007', 40, 'TravelPet', 0, 'USD', 'Vietnam', NOW(), NOW()),
(88, 'Dog Toys Pack', 'dog-toys', '12-pack assorted dog toys, includes squeaky toys', 'Hours of fun', '/images/products/pets/dog-toys.jpg', 24.99, 19.99, 'PET-008', 100, 'PlayPup', 0, 'USD', 'China', NOW(), NOW()),
(89, 'Cat Toys Set', 'cat-toys', '15-piece cat toy set, with wand, balls, and mice', 'Entertain your cat', '/images/products/pets/cat-toys.jpg', 19.99, 16.99, 'PET-009', 120, 'CatPlay', 0, 'USD', 'China', NOW(), NOW()),
(90, 'Pet Grooming Kit', 'pet-grooming', '7-piece pet grooming kit, brushes and nail clippers', 'Pamper your pet', '/images/products/pets/pet-grooming.jpg', 29.99, 24.99, 'PET-010', 60, 'GroomPro', 1, 'USD', 'USA', NOW(), NOW()),

-- Category: Food & Beverages (IDs 91-100)
(91, 'Gourmet Coffee Beans', 'coffee-beans', '100% Arabica whole bean coffee, medium roast, 2lb', 'Rich and aromatic', '/images/products/food/coffee-beans.jpg', 24.99, 19.99, 'FOOD-001', 80, 'BeanMaster', 1, 'USD', 'Colombia', NOW(), NOW()),
(92, 'Organic Green Tea', 'green-tea', 'Organic loose leaf green tea, 4oz tin', 'Refreshing and healthy', '/images/products/food/green-tea.jpg', 16.99, 14.99, 'FOOD-002', 100, 'TeaGarden', 0, 'USD', 'Japan', NOW(), NOW()),
(93, 'Dark Chocolate Bar', 'dark-chocolate', '70% cocoa dark chocolate, single origin, 3.5oz', 'Indulgent treat', '/images/products/food/dark-chocolate.jpg', 5.99, 4.99, 'FOOD-003', 200, 'ChocoArt', 0, 'USD', 'Belgium', NOW(), NOW()),
(94, 'Olive Oil Set', 'olive-oil', 'Extra virgin olive oil set, 2 bottles, flavored', 'Culinary essential', '/images/products/food/olive-oil.jpg', 29.99, 24.99, 'FOOD-004', 50, 'Olivia', 1, 'USD', 'Italy', NOW(), NOW()),
(95, 'Gourmet Snack Box', 'snack-box', 'Assorted gourmet snacks, 15 items', 'Perfect gift', '/images/products/food/snack-box.jpg', 39.99, 34.99, 'FOOD-005', 40, 'SnackHub', 0, 'USD', 'USA', NOW(), NOW()),
(96, 'Honey Jar', 'honey', 'Raw wildflower honey, 16oz glass jar', 'Natural sweetness', '/images/products/food/honey.jpg', 12.99, 10.99, 'FOOD-006', 120, 'BeeHappy', 0, 'USD', 'USA', NOW(), NOW()),
(97, 'Pasta Set', 'pasta-set', 'Artisan pasta variety pack, 4 shapes', 'Italian dinner', '/images/products/food/pasta-set.jpg', 18.99, 16.99, 'FOOD-007', 70, 'PastaArt', 0, 'USD', 'Italy', NOW(), NOW()),
(98, 'Hot Sauce Collection', 'hot-sauce', 'Set of 6 artisanal hot sauces, varying heat', 'Spice up your life', '/images/products/food/hot-sauce.jpg', 24.99, 19.99, 'FOOD-008', 60, 'SpiceMaster', 1, 'USD', 'USA', NOW(), NOW()),
(99, 'Trail Mix', 'trail-mix', 'Healthy trail mix, nuts and dried fruits, 2lb', 'Energy boost', '/images/products/food/trail-mix.jpg', 16.99, 14.99, 'FOOD-009', 90, 'NatureMix', 0, 'USD', 'USA', NOW(), NOW()),
(100, 'Wine Gift Set', 'wine-set', '2-bottle wine gift set with glasses and opener', 'Celebrate in style', '/images/products/food/wine-set.jpg', 49.99, 39.99, 'FOOD-010', 30, 'VineyardSelect', 1, 'USD', 'France', NOW(), NOW());

-- =====================================================
-- LINK PRODUCTS TO CATEGORIES
-- =====================================================
-- Electronics (Category ID: 1) - Products 1-10
INSERT INTO `product_categories` (`product_id`, `category_id`, `created_at`, `updated_at`) VALUES
(1, 1, NOW(), NOW()), (2, 1, NOW(), NOW()), (3, 1, NOW(), NOW()), (4, 1, NOW(), NOW()), (5, 1, NOW(), NOW()),
(6, 1, NOW(), NOW()), (7, 1, NOW(), NOW()), (8, 1, NOW(), NOW()), (9, 1, NOW(), NOW()), (10, 1, NOW(), NOW());

-- Fashion (Category ID: 2) - Products 11-20
INSERT INTO `product_categories` (`product_id`, `category_id`, `created_at`, `updated_at`) VALUES
(11, 2, NOW(), NOW()), (12, 2, NOW(), NOW()), (13, 2, NOW(), NOW()), (14, 2, NOW(), NOW()), (15, 2, NOW(), NOW()),
(16, 2, NOW(), NOW()), (17, 2, NOW(), NOW()), (18, 2, NOW(), NOW()), (19, 2, NOW(), NOW()), (20, 2, NOW(), NOW());

-- Home & Living (Category ID: 3) - Products 21-30
INSERT INTO `product_categories` (`product_id`, `category_id`, `created_at`, `updated_at`) VALUES
(21, 3, NOW(), NOW()), (22, 3, NOW(), NOW()), (23, 3, NOW(), NOW()), (24, 3, NOW(), NOW()), (25, 3, NOW(), NOW()),
(26, 3, NOW(), NOW()), (27, 3, NOW(), NOW()), (28, 3, NOW(), NOW()), (29, 3, NOW(), NOW()), (30, 3, NOW(), NOW());

-- Sports & Outdoors (Category ID: 4) - Products 31-40
INSERT INTO `product_categories` (`product_id`, `category_id`, `created_at`, `updated_at`) VALUES
(31, 4, NOW(), NOW()), (32, 4, NOW(), NOW()), (33, 4, NOW(), NOW()), (34, 4, NOW(), NOW()), (35, 4, NOW(), NOW()),
(36, 4, NOW(), NOW()), (37, 4, NOW(), NOW()), (38, 4, NOW(), NOW()), (39, 4, NOW(), NOW()), (40, 4, NOW(), NOW());

-- Books & Media (Category ID: 5) - Products 41-50
INSERT INTO `product_categories` (`product_id`, `category_id`, `created_at`, `updated_at`) VALUES
(41, 5, NOW(), NOW()), (42, 5, NOW(), NOW()), (43, 5, NOW(), NOW()), (44, 5, NOW(), NOW()), (45, 5, NOW(), NOW()),
(46, 5, NOW(), NOW()), (47, 5, NOW(), NOW()), (48, 5, NOW(), NOW()), (49, 5, NOW(), NOW()), (50, 5, NOW(), NOW());

-- Beauty & Health (Category ID: 6) - Products 51-60
INSERT INTO `product_categories` (`product_id`, `category_id`, `created_at`, `updated_at`) VALUES
(51, 6, NOW(), NOW()), (52, 6, NOW(), NOW()), (53, 6, NOW(), NOW()), (54, 6, NOW(), NOW()), (55, 6, NOW(), NOW()),
(56, 6, NOW(), NOW()), (57, 6, NOW(), NOW()), (58, 6, NOW(), NOW()), (59, 6, NOW(), NOW()), (60, 6, NOW(), NOW());

-- Toys & Games (Category ID: 7) - Products 61-70
INSERT INTO `product_categories` (`product_id`, `category_id`, `created_at`, `updated_at`) VALUES
(61, 7, NOW(), NOW()), (62, 7, NOW(), NOW()), (63, 7, NOW(), NOW()), (64, 7, NOW(), NOW()), (65, 7, NOW(), NOW()),
(66, 7, NOW(), NOW()), (67, 7, NOW(), NOW()), (68, 7, NOW(), NOW()), (69, 7, NOW(), NOW()), (70, 7, NOW(), NOW());

-- Automotive (Category ID: 8) - Products 71-80
INSERT INTO `product_categories` (`product_id`, `category_id`, `created_at`, `updated_at`) VALUES
(71, 8, NOW(), NOW()), (72, 8, NOW(), NOW()), (73, 8, NOW(), NOW()), (74, 8, NOW(), NOW()), (75, 8, NOW(), NOW()),
(76, 8, NOW(), NOW()), (77, 8, NOW(), NOW()), (78, 8, NOW(), NOW()), (79, 8, NOW(), NOW()), (80, 8, NOW(), NOW());

-- Pet Supplies (Category ID: 9) - Products 81-90
INSERT INTO `product_categories` (`product_id`, `category_id`, `created_at`, `updated_at`) VALUES
(81, 9, NOW(), NOW()), (82, 9, NOW(), NOW()), (83, 9, NOW(), NOW()), (84, 9, NOW(), NOW()), (85, 9, NOW(), NOW()),
(86, 9, NOW(), NOW()), (87, 9, NOW(), NOW()), (88, 9, NOW(), NOW()), (89, 9, NOW(), NOW()), (90, 9, NOW(), NOW());

-- Food & Beverages (Category ID: 10) - Products 91-100
INSERT INTO `product_categories` (`product_id`, `category_id`, `created_at`, `updated_at`) VALUES
(91, 10, NOW(), NOW()), (92, 10, NOW(), NOW()), (93, 10, NOW(), NOW()), (94, 10, NOW(), NOW()), (95, 10, NOW(), NOW()),
(96, 10, NOW(), NOW()), (97, 10, NOW(), NOW()), (98, 10, NOW(), NOW()), (99, 10, NOW(), NOW()), (100, 10, NOW(), NOW());

-- =====================================================
-- INSERT VARIATIONS (Product Attribute Types)
-- =====================================================
INSERT INTO `variations` (`id`, `name`, `slug`, `description`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'Size', 'size', 'Product size variations', 1, 1, NOW(), NOW()),
(2, 'Color', 'color', 'Product color variations', 1, 2, NOW(), NOW()),
(3, 'Storage', 'storage', 'Storage capacity', 1, 3, NOW(), NOW()),
(4, 'Weight', 'weight', 'Weight options', 1, 4, NOW(), NOW()),
(5, 'Capacity', 'capacity', 'Volume/Liter capacity', 1, 5, NOW(), NOW()),
(6, 'Type', 'type', 'Product type variations', 1, 6, NOW(), NOW());

-- =====================================================
-- INSERT VARIATION OPTIONS
-- Note: variation_id references the variations table (1=Size, 2=Color, etc.)
-- =====================================================
INSERT INTO `variation_options` (`id`, `variation_id`, `value`, `slug`, `color`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES

-- Storage options (variation_id = 3)
(1, 3, '128GB', '128gb', NULL, 1, 1, NOW(), NOW()),
(2, 3, '256GB', '256gb', NULL, 2, 1, NOW(), NOW()),
(3, 3, '512GB', '512gb', NULL, 3, 1, NOW(), NOW()),

-- Color options (variation_id = 2)
(4, 2, 'Black', 'black', '#000000', 1, 1, NOW(), NOW()),
(5, 2, 'White', 'white', '#FFFFFF', 2, 1, NOW(), NOW()),
(6, 2, 'Blue', 'blue', '#0000FF', 3, 1, NOW(), NOW()),
(7, 2, 'Red', 'red', '#FF0000', 4, 1, NOW(), NOW()),
(8, 2, 'Pink', 'pink', '#FFC0CB', 5, 1, NOW(), NOW()),
(9, 2, 'Nude', 'nude', '#F2D0A7', 6, 1, NOW(), NOW()),
(10, 2, 'Gray', 'gray', '#808080', 7, 1, NOW(), NOW()),

-- Type options (variation_id = 6)
(11, 6, 'Standard', 'standard', NULL, 1, 1, NOW(), NOW()),
(12, 6, 'Pro', 'pro', NULL, 2, 1, NOW(), NOW()),

-- Size options (variation_id = 1)
(13, 1, 'XS', 'xs', NULL, 1, 1, NOW(), NOW()),
(14, 1, 'S', 's', NULL, 2, 1, NOW(), NOW()),
(15, 1, 'M', 'm', NULL, 3, 1, NOW(), NOW()),
(16, 1, 'L', 'l', NULL, 4, 1, NOW(), NOW()),
(17, 1, 'XL', 'xl', NULL, 5, 1, NOW(), NOW()),
(18, 1, 'XXL', 'xxl', NULL, 6, 1, NOW(), NOW()),
(19, 1, '40', '40', NULL, 7, 1, NOW(), NOW()),
(20, 1, '41', '41', NULL, 8, 1, NOW(), NOW()),
(21, 1, '42', '42', NULL, 9, 1, NOW(), NOW()),
(22, 1, '43', '43', NULL, 10, 1, NOW(), NOW()),
(23, 1, '44', '44', NULL, 11, 1, NOW(), NOW()),
(24, 1, 'Twin', 'twin', NULL, 12, 1, NOW(), NOW()),
(25, 1, 'Full', 'full', NULL, 13, 1, NOW(), NOW()),
(26, 1, 'Queen', 'queen', NULL, 14, 1, NOW(), NOW()),
(27, 1, 'King', 'king', NULL, 15, 1, NOW(), NOW()),
(28, 1, '30ml', '30ml', NULL, 16, 1, NOW(), NOW()),
(29, 1, '50ml', '50ml', NULL, 17, 1, NOW(), NOW()),
(30, 1, '100ml', '100ml', NULL, 18, 1, NOW(), NOW()),

-- Weight options (variation_id = 4)
(31, 4, '1kg', '1kg', NULL, 1, 1, NOW(), NOW()),
(32, 4, '2kg', '2kg', NULL, 2, 1, NOW(), NOW()),
(33, 4, '5kg', '5kg', NULL, 3, 1, NOW(), NOW()),
(34, 4, '10kg', '10kg', NULL, 4, 1, NOW(), NOW()),
(35, 4, '20kg', '20kg', NULL, 5, 1, NOW(), NOW()),
(36, 4, '30kg', '30kg', NULL, 6, 1, NOW(), NOW()),

-- Capacity options (variation_id = 5)
(37, 5, '10L', '10l', NULL, 1, 1, NOW(), NOW()),
(38, 5, '20L', '20l', NULL, 2, 1, NOW(), NOW()),
(39, 5, '30L', '30l', NULL, 3, 1, NOW(), NOW()),
(40, 5, '40L', '40l', NULL, 4, 1, NOW(), NOW()),
(41, 5, '50L', '50l', NULL, 5, 1, NOW(), NOW()),
(42, 5, '60L', '60l', NULL, 6, 1, NOW(), NOW());

-- =====================================================
-- INSERT PRODUCT VARIATIONS
-- =====================================================
INSERT INTO `product_variations` (`id`, `product_id`, `sku`, `price`, `sale_price`, `stock_quantity`, `manage_stock`, `weight`, `image`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES

-- Product 1: Smartphone X Pro (3 variations - storage)
(1, 1, 'ELEC-001-128', 899.99, 849.99, 20, 1, 0.45, '/images/products/variations/smartphone-128gb.jpg', 1, NOW(), NOW(), NULL),
(2, 1, 'ELEC-001-256', 999.99, 949.99, 15, 1, 0.45, '/images/products/variations/smartphone-256gb.jpg', 1, NOW(), NOW(), NULL),
(3, 1, 'ELEC-001-512', 1099.99, 1049.99, 10, 1, 0.46, '/images/products/variations/smartphone-512gb.jpg', 1, NOW(), NOW(), NULL),

-- Product 3: Wireless Headphones (3 variations - color)
(4, 3, 'ELEC-003-BLK', 179.99, 159.99, 30, 1, 0.35, '/images/products/variations/headphones-black.jpg', 1, NOW(), NOW(), NULL),
(5, 3, 'ELEC-003-WHT', 179.99, 159.99, 30, 1, 0.35, '/images/products/variations/headphones-white.jpg', 1, NOW(), NOW(), NULL),
(6, 3, 'ELEC-003-BLU', 179.99, 159.99, 20, 1, 0.35, '/images/products/variations/headphones-blue.jpg', 1, NOW(), NOW(), NULL),

-- Product 7: Wireless Earbuds (3 variations - color)
(7, 7, 'ELEC-007-BLK', 69.99, 59.99, 25, 1, 0.08, '/images/products/variations/earbuds-black.jpg', 1, NOW(), NOW(), NULL),
(8, 7, 'ELEC-007-WHT', 69.99, 59.99, 25, 1, 0.08, '/images/products/variations/earbuds-white.jpg', 1, NOW(), NOW(), NULL),
(9, 7, 'ELEC-007-BLU', 69.99, 59.99, 20, 1, 0.08, '/images/products/variations/earbuds-blue.jpg', 1, NOW(), NOW(), NULL),

-- Product 10: 4K Monitor (2 variations - type)
(10, 10, 'ELEC-010-STD', 379.99, 359.99, 15, 1, 8.50, '/images/products/variations/monitor-std.jpg', 1, NOW(), NOW(), NULL),
(11, 10, 'ELEC-010-PRO', 429.99, 399.99, 10, 1, 8.75, '/images/products/variations/monitor-pro.jpg', 1, NOW(), NOW(), NULL),

-- Product 11: Men's Denim Jacket (5 variations - size)
(12, 11, 'FASH-001-S', 79.99, 69.99, 10, 1, 1.20, '/images/products/variations/jacket-s.jpg', 1, NOW(), NOW(), NULL),
(13, 11, 'FASH-001-M', 79.99, 69.99, 15, 1, 1.25, '/images/products/variations/jacket-m.jpg', 1, NOW(), NOW(), NULL),
(14, 11, 'FASH-001-L', 79.99, 69.99, 15, 1, 1.30, '/images/products/variations/jacket-l.jpg', 1, NOW(), NOW(), NULL),
(15, 11, 'FASH-001-XL', 79.99, 69.99, 10, 1, 1.35, '/images/products/variations/jacket-xl.jpg', 1, NOW(), NOW(), NULL),
(16, 11, 'FASH-001-XXL', 79.99, 69.99, 5, 1, 1.40, '/images/products/variations/jacket-xxl.jpg', 1, NOW(), NOW(), NULL),

-- Product 12: Women's Summer Dress (4 variations - size)
(17, 12, 'FASH-002-XS', 49.99, 44.99, 10, 1, 0.40, '/images/products/variations/dress-xs.jpg', 1, NOW(), NOW(), NULL),
(18, 12, 'FASH-002-S', 49.99, 44.99, 12, 1, 0.45, '/images/products/variations/dress-s.jpg', 1, NOW(), NOW(), NULL),
(19, 12, 'FASH-002-M', 49.99, 44.99, 15, 1, 0.48, '/images/products/variations/dress-m.jpg', 1, NOW(), NOW(), NULL),
(20, 12, 'FASH-002-L', 49.99, 44.99, 12, 1, 0.50, '/images/products/variations/dress-l.jpg', 1, NOW(), NOW(), NULL),

-- Product 13: Leather Sneakers (5 variations - size)
(21, 13, 'FASH-003-39', 69.99, 64.99, 8, 1, 0.88, '/images/products/variations/sneakers-39.jpg', 1, NOW(), NOW(), NULL),
(22, 13, 'FASH-003-40', 69.99, 64.99, 10, 1, 0.90, '/images/products/variations/sneakers-40.jpg', 1, NOW(), NOW(), NULL),
(23, 13, 'FASH-003-41', 69.99, 64.99, 12, 1, 0.92, '/images/products/variations/sneakers-41.jpg', 1, NOW(), NOW(), NULL),
(24, 13, 'FASH-003-42', 69.99, 64.99, 12, 1, 0.94, '/images/products/variations/sneakers-42.jpg', 1, NOW(), NOW(), NULL),
(25, 13, 'FASH-003-43', 69.99, 64.99, 10, 1, 0.96, '/images/products/variations/sneakers-43.jpg', 1, NOW(), NOW(), NULL),

-- Product 15: Cotton T-Shirt Pack (5 variations - size)
(26, 15, 'FASH-005-XS', 24.99, 19.99, 25, 1, 0.38, '/images/products/variations/tshirt-xs.jpg', 1, NOW(), NOW(), NULL),
(27, 15, 'FASH-005-S', 24.99, 19.99, 30, 1, 0.40, '/images/products/variations/tshirt-s.jpg', 1, NOW(), NOW(), NULL),
(28, 15, 'FASH-005-M', 24.99, 19.99, 35, 1, 0.42, '/images/products/variations/tshirt-m.jpg', 1, NOW(), NOW(), NULL),
(29, 15, 'FASH-005-L', 24.99, 19.99, 35, 1, 0.44, '/images/products/variations/tshirt-l.jpg', 1, NOW(), NOW(), NULL),
(30, 15, 'FASH-005-XL', 24.99, 19.99, 30, 1, 0.46, '/images/products/variations/tshirt-xl.jpg', 1, NOW(), NOW(), NULL),

-- Product 16: Running Shoes (5 variations - size)
(31, 16, 'FASH-006-39', 79.99, 74.99, 8, 1, 0.83, '/images/products/variations/running-39.jpg', 1, NOW(), NOW(), NULL),
(32, 16, 'FASH-006-40', 79.99, 74.99, 10, 1, 0.85, '/images/products/variations/running-40.jpg', 1, NOW(), NOW(), NULL),
(33, 16, 'FASH-006-41', 79.99, 74.99, 12, 1, 0.87, '/images/products/variations/running-41.jpg', 1, NOW(), NOW(), NULL),
(34, 16, 'FASH-006-42', 79.99, 74.99, 12, 1, 0.89, '/images/products/variations/running-42.jpg', 1, NOW(), NOW(), NULL),
(35, 16, 'FASH-006-43', 79.99, 74.99, 10, 1, 0.91, '/images/products/variations/running-43.jpg', 1, NOW(), NOW(), NULL),

-- Product 21: Memory Foam Mattress (4 variations - size)
(36, 21, 'HOME-001-TWIN', 299.99, 279.99, 8, 1, 25.00, '/images/products/variations/mattress-twin.jpg', 1, NOW(), NOW(), NULL),
(37, 21, 'HOME-001-FULL', 349.99, 329.99, 6, 1, 30.00, '/images/products/variations/mattress-full.jpg', 1, NOW(), NOW(), NULL),
(38, 21, 'HOME-001-QUEEN', 399.99, 379.99, 10, 1, 35.00, '/images/products/variations/mattress-queen.jpg', 1, NOW(), NOW(), NULL),
(39, 21, 'HOME-001-KING', 449.99, 429.99, 5, 1, 40.00, '/images/products/variations/mattress-king.jpg', 1, NOW(), NOW(), NULL),

-- Product 23: Cotton Bed Sheet Set (4 variations - size)
(40, 23, 'HOME-003-TWIN', 49.99, 44.99, 15, 1, 1.50, '/images/products/variations/sheets-twin.jpg', 1, NOW(), NOW(), NULL),
(41, 23, 'HOME-003-FULL', 59.99, 54.99, 15, 1, 1.80, '/images/products/variations/sheets-full.jpg', 1, NOW(), NOW(), NULL),
(42, 23, 'HOME-003-QUEEN', 69.99, 64.99, 20, 1, 2.00, '/images/products/variations/sheets-queen.jpg', 1, NOW(), NOW(), NULL),
(43, 23, 'HOME-003-KING', 79.99, 74.99, 12, 1, 2.20, '/images/products/variations/sheets-king.jpg', 1, NOW(), NOW(), NULL),

-- Product 33: Dumbbell Set (4 variations - weight)
(44, 33, 'SPRT-003-5KG', 39.99, 34.99, 20, 1, 5.00, '/images/products/variations/dumbbell-5kg.jpg', 1, NOW(), NOW(), NULL),
(45, 33, 'SPRT-003-10KG', 49.99, 44.99, 15, 1, 10.00, '/images/products/variations/dumbbell-10kg.jpg', 1, NOW(), NOW(), NULL),
(46, 33, 'SPRT-003-20KG', 69.99, 64.99, 12, 1, 20.00, '/images/products/variations/dumbbell-20kg.jpg', 1, NOW(), NOW(), NULL),
(47, 33, 'SPRT-003-30KG', 89.99, 84.99, 8, 1, 30.00, '/images/products/variations/dumbbell-30kg.jpg', 1, NOW(), NOW(), NULL),

-- Product 37: Hiking Backpack (4 variations - capacity)
(48, 37, 'SPRT-007-30L', 39.99, 34.99, 15, 1, 1.00, '/images/products/variations/backpack-30l.jpg', 1, NOW(), NOW(), NULL),
(49, 37, 'SPRT-007-40L', 49.99, 44.99, 12, 1, 1.20, '/images/products/variations/backpack-40l.jpg', 1, NOW(), NOW(), NULL),
(50, 37, 'SPRT-007-50L', 59.99, 54.99, 10, 1, 1.40, '/images/products/variations/backpack-50l.jpg', 1, NOW(), NOW(), NULL),
(51, 37, 'SPRT-007-60L', 69.99, 64.99, 8, 1, 1.60, '/images/products/variations/backpack-60l.jpg', 1, NOW(), NOW(), NULL),

-- Product 51: Anti-Aging Cream (3 variations - size)
(52, 51, 'BEAU-001-30ML', 39.99, 34.99, 20, 1, 0.15, '/images/products/variations/cream-30ml.jpg', 1, NOW(), NOW(), NULL),
(53, 51, 'BEAU-001-50ML', 49.99, 44.99, 15, 1, 0.20, '/images/products/variations/cream-50ml.jpg', 1, NOW(), NOW(), NULL),
(54, 51, 'BEAU-001-100ML', 69.99, 59.99, 10, 1, 0.30, '/images/products/variations/cream-100ml.jpg', 1, NOW(), NOW(), NULL),

-- Product 57: Lipstick Set (3 variations - color)
(55, 57, 'BEAU-007-NUDE', 29.99, 24.99, 18, 1, 0.10, '/images/products/variations/lipstick-nude.jpg', 1, NOW(), NOW(), NULL),
(56, 57, 'BEAU-007-RED', 29.99, 24.99, 18, 1, 0.10, '/images/products/variations/lipstick-red.jpg', 1, NOW(), NOW(), NULL),
(57, 57, 'BEAU-007-PINK', 29.99, 24.99, 18, 1, 0.10, '/images/products/variations/lipstick-pink.jpg', 1, NOW(), NOW(), NULL);

-- =====================================================
-- INSERT PRODUCT VARIATION OPTIONS (Pivot Table)
-- Links product_variations to variation_options
-- =====================================================
INSERT INTO `product_variation_options` (`id`, `product_variation_id`, `variation_option_id`, `created_at`, `updated_at`) VALUES

-- Smartphone variations linking to storage options
(1, 1, 1, NOW(), NOW()),  -- 128GB
(2, 2, 2, NOW(), NOW()),  -- 256GB
(3, 3, 3, NOW(), NOW()),  -- 512GB

-- Headphones variations linking to color options
(4, 4, 5, NOW(), NOW()),  -- Black
(5, 5, 6, NOW(), NOW()),  -- White
(6, 6, 7, NOW(), NOW()),  -- Blue

-- Earbuds variations linking to color options
(7, 7, 5, NOW(), NOW()),  -- Black
(8, 8, 6, NOW(), NOW()),  -- White
(9, 9, 7, NOW(), NOW()),  -- Blue

-- Monitor variations linking to type options
(10, 10, 11, NOW(), NOW()), -- Standard
(11, 11, 12, NOW(), NOW()), -- Pro

-- Jacket variations linking to size options
(12, 12, 14, NOW(), NOW()), -- S
(13, 13, 15, NOW(), NOW()), -- M
(14, 14, 16, NOW(), NOW()), -- L
(15, 15, 17, NOW(), NOW()), -- XL
(16, 16, 18, NOW(), NOW()), -- XXL

-- Dress variations linking to size options
(17, 17, 13, NOW(), NOW()), -- XS
(18, 18, 14, NOW(), NOW()), -- S
(19, 19, 15, NOW(), NOW()), -- M
(20, 20, 16, NOW(), NOW()), -- L

-- Sneakers variations linking to size options
(21, 21, 19, NOW(), NOW()), -- 39
(22, 22, 20, NOW(), NOW()), -- 40
(23, 23, 21, NOW(), NOW()), -- 41
(24, 24, 22, NOW(), NOW()), -- 42
(25, 25, 23, NOW(), NOW()), -- 43

-- T-Shirt variations linking to size options
(26, 26, 13, NOW(), NOW()), -- XS
(27, 27, 14, NOW(), NOW()), -- S
(28, 28, 15, NOW(), NOW()), -- M
(29, 29, 16, NOW(), NOW()), -- L
(30, 30, 17, NOW(), NOW()), -- XL

-- Running shoes variations linking to size options
(31, 31, 19, NOW(), NOW()), -- 39
(32, 32, 20, NOW(), NOW()), -- 40
(33, 33, 21, NOW(), NOW()), -- 41
(34, 34, 22, NOW(), NOW()), -- 42
(35, 35, 23, NOW(), NOW()), -- 43

-- Mattress variations linking to size options
(36, 36, 24, NOW(), NOW()), -- Twin
(37, 37, 25, NOW(), NOW()), -- Full
(38, 38, 26, NOW(), NOW()), -- Queen
(39, 39, 27, NOW(), NOW()), -- King

-- Bed sheets variations linking to size options
(40, 40, 24, NOW(), NOW()), -- Twin
(41, 41, 25, NOW(), NOW()), -- Full
(42, 42, 26, NOW(), NOW()), -- Queen
(43, 43, 27, NOW(), NOW()), -- King

-- Dumbbell variations linking to weight options
(44, 44, 33, NOW(), NOW()), -- 5kg
(45, 45, 34, NOW(), NOW()), -- 10kg
(46, 46, 35, NOW(), NOW()), -- 20kg
(47, 47, 36, NOW(), NOW()), -- 30kg

-- Backpack variations linking to capacity options
(48, 48, 39, NOW(), NOW()), -- 30L
(49, 49, 40, NOW(), NOW()), -- 40L
(50, 50, 41, NOW(), NOW()), -- 50L
(51, 51, 42, NOW(), NOW()), -- 60L

-- Cream variations linking to size options
(52, 52, 28, NOW(), NOW()), -- 30ml
(53, 53, 29, NOW(), NOW()), -- 50ml
(54, 54, 30, NOW(), NOW()), -- 100ml

-- Lipstick variations linking to color options
(55, 55, 10, NOW(), NOW()), -- Nude
(56, 56, 8, NOW(), NOW()),  -- Red
(57, 57, 9, NOW(), NOW());  -- Pink

-- =====================================================
-- INSERT ORDERS FOR 10 USERS
-- =====================================================
INSERT INTO `orders` (`id`, `user_id`, `is_guest`, `external_id`, `payment_intent_id`, `printful_order_id`, 
                      `customer_name`, `customer_email`, `customer_phone`, `address`, `city`, `state_code`, 
                      `country_code`, `zip`, `subtotal`, `shipping_cost`, `total_cost`, `status`, 
                      `items_payload`, `response`, `status_code`, `created_at`, `updated_at`) VALUES

-- User 1: John Smith (Platinum, loyal customer - 6 orders over time)
(1, 1, 0, 'ORD-2024-001', 'pi_1234567890', 'PF-1001', 'John Smith', 'john.smith@email.com', '+1-212-555-0101', 
 '123 Broadway Ave, Apt 4B', 'New York', 'NY', 'US', '10001', 1299.98, 0.00, 1299.98, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 180 DAY), NOW()),

(2, 1, 0, 'ORD-2024-002', 'pi_1234567891', 'PF-1002', 'John Smith', 'john.smith@email.com', '+1-212-555-0101', 
 '123 Broadway Ave, Apt 4B', 'New York', 'NY', 'US', '10001', 899.99, 0.00, 899.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),

(3, 1, 0, 'ORD-2024-003', 'pi_1234567892', 'PF-1003', 'John Smith', 'john.smith@email.com', '+1-212-555-0101', 
 '123 Broadway Ave, Apt 4B', 'New York', 'NY', 'US', '10001', 399.99, 25.00, 424.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),

(4, 1, 0, 'ORD-2024-004', 'pi_1234567893', 'PF-1004', 'John Smith', 'john.smith@email.com', '+1-212-555-0101', 
 '123 Broadway Ave, Apt 4B', 'New York', 'NY', 'US', '10001', 149.99, 0.00, 149.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),

(5, 1, 0, 'ORD-2024-005', 'pi_1234567894', 'PF-1005', 'John Smith', 'john.smith@email.com', '+1-212-555-0101', 
 '123 Broadway Ave, Apt 4B', 'New York', 'NY', 'US', '10001', 79.99, 0.00, 79.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),

(6, 1, 0, 'ORD-2024-006', 'pi_1234567895', 'PF-1006', 'John Smith', 'john.smith@email.com', '+1-212-555-0101', 
 '123 Broadway Ave, Apt 4B', 'New York', 'NY', 'US', '10001', 229.99, 0.00, 229.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),

-- User 2: Sarah Johnson (Gold, regular shopper - 4 orders)
(7, 2, 0, 'ORD-2024-007', 'pi_2234567890', 'PF-2001', 'Sarah Johnson', 'sarah.j@email.com', '+1-310-555-0202', 
 '456 Sunset Blvd, Suite 789', 'Los Angeles', 'CA', 'US', '90001', 189.99, 0.00, 189.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),

(8, 2, 0, 'ORD-2024-008', 'pi_2234567891', 'PF-2002', 'Sarah Johnson', 'sarah.j@email.com', '+1-310-555-0202', 
 '456 Sunset Blvd, Suite 789', 'Los Angeles', 'CA', 'US', '90001', 259.99, 0.00, 259.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 100 DAY), NOW()),

(9, 2, 0, 'ORD-2024-009', 'pi_2234567892', 'PF-2003', 'Sarah Johnson', 'sarah.j@email.com', '+1-310-555-0202', 
 '456 Sunset Blvd, Suite 789', 'Los Angeles', 'CA', 'US', '90001', 89.99, 0.00, 89.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),

(10, 2, 0, 'ORD-2024-010', 'pi_2234567893', 'PF-2004', 'Sarah Johnson', 'sarah.j@email.com', '+1-310-555-0202', 
 '456 Sunset Blvd, Suite 789', 'Los Angeles', 'CA', 'US', '90001', 149.99, 15.00, 164.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),

-- User 3: Michael Brown (Silver, medium engagement - 3 orders)
(11, 3, 0, 'ORD-2024-011', 'pi_3234567890', 'PF-3001', 'Michael Brown', 'michael.b@email.com', '+44-20-7946-0138', 
 '789 Oxford Street', 'London', 'LDN', 'UK', 'W1D 1BS', 1299.99, 0.00, 1299.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),

(12, 3, 0, 'ORD-2024-012', 'pi_3234567891', 'PF-3002', 'Michael Brown', 'michael.b@email.com', '+44-20-7946-0138', 
 '789 Oxford Street', 'London', 'LDN', 'UK', 'W1D 1BS', 199.99, 0.00, 199.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),

(13, 3, 0, 'ORD-2024-013', 'pi_3234567892', 'PF-3003', 'Michael Brown', 'michael.b@email.com', '+44-20-7946-0138', 
 '789 Oxford Street', 'London', 'LDN', 'UK', 'W1D 1BS', 79.99, 10.00, 89.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

-- User 4: Emily Davis (Bronze, new but active - 2 orders)
(14, 4, 0, 'ORD-2024-014', 'pi_4234567890', 'PF-4001', 'Emily Davis', 'emily.d@email.com', '+1-416-555-0303', 
 '321 Queen Street West', 'Toronto', 'ON', 'CA', 'M5V 2A4', 59.99, 0.00, 59.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),

(15, 4, 0, 'ORD-2024-015', 'pi_4234567891', 'PF-4002', 'Emily Davis', 'emily.d@email.com', '+1-416-555-0303', 
 '321 Queen Street West', 'Toronto', 'ON', 'CA', 'M5V 2A4', 89.99, 0.00, 89.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 5: David Wilson (AT-RISK - hasn't purchased in 60+ days)
(16, 5, 0, 'ORD-2024-016', 'pi_5234567890', 'PF-5001', 'David Wilson', 'david.w@email.com', '+1-305-555-0404', 
 '567 Collins Avenue', 'Miami', 'FL', 'US', '33139', 199.99, 0.00, 199.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),

(17, 5, 0, 'ORD-2024-017', 'pi_5234567891', 'PF-5002', 'David Wilson', 'david.w@email.com', '+1-305-555-0404', 
 '567 Collins Avenue', 'Miami', 'FL', 'US', '33139', 89.99, 0.00, 89.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),

(18, 5, 0, 'ORD-2024-018', 'pi_5234567892', 'PF-5003', 'David Wilson', 'david.w@email.com', '+1-305-555-0404', 
 '567 Collins Avenue', 'Miami', 'FL', 'US', '33139', 149.99, 15.00, 164.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 65 DAY), NOW()),

-- User 6: Jessica Martinez (New, first order)
(19, 6, 0, 'ORD-2024-019', 'pi_6234567890', 'PF-6001', 'Jessica Martinez', 'jessica.m@email.com', '+52-55-1234-5678', 
 '890 Reforma Avenue', 'Mexico City', 'CDMX', 'MX', '06500', 39.99, 0.00, 39.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL - very high churn risk, last purchase 90+ days ago)
(20, 7, 0, 'ORD-2024-020', 'pi_7234567890', 'PF-7001', 'Robert Taylor', 'robert.t@email.com', '+1-617-555-0505', 
 '432 Beacon Street', 'Boston', 'MA', 'US', '02115', 129.99, 0.00, 129.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),

(21, 7, 0, 'ORD-2024-021', 'pi_7234567891', 'PF-7002', 'Robert Taylor', 'robert.t@email.com', '+1-617-555-0505', 
 '432 Beacon Street', 'Boston', 'MA', 'US', '02115', 79.99, 10.00, 89.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 100 DAY), NOW()),

(22, 7, 0, 'ORD-2024-022', 'pi_7234567892', 'PF-7003', 'Robert Taylor', 'robert.t@email.com', '+1-617-555-0505', 
 '432 Beacon Street', 'Boston', 'MA', 'US', '02115', 44.99, 0.00, 44.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 95 DAY), NOW()),

-- User 8: Lisa Anderson (Gold, frequent shopper - 5 orders)
(23, 8, 0, 'ORD-2024-023', 'pi_8234567890', 'PF-8001', 'Lisa Anderson', 'lisa.a@email.com', '+1-206-555-0606', 
 '753 Pike Street', 'Seattle', 'WA', 'US', '98101', 129.99, 0.00, 129.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),

(24, 8, 0, 'ORD-2024-024', 'pi_8234567891', 'PF-8002', 'Lisa Anderson', 'lisa.a@email.com', '+1-206-555-0606', 
 '753 Pike Street', 'Seattle', 'WA', 'US', '98101', 89.99, 0.00, 89.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 75 DAY), NOW()),

(25, 8, 0, 'ORD-2024-025', 'pi_8234567892', 'PF-8003', 'Lisa Anderson', 'lisa.a@email.com', '+1-206-555-0606', 
 '753 Pike Street', 'Seattle', 'WA', 'US', '98101', 159.99, 0.00, 159.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),

(26, 8, 0, 'ORD-2024-026', 'pi_8234567893', 'PF-8004', 'Lisa Anderson', 'lisa.a@email.com', '+1-206-555-0606', 
 '753 Pike Street', 'Seattle', 'WA', 'US', '98101', 49.99, 0.00, 49.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),

(27, 8, 0, 'ORD-2024-027', 'pi_8234567894', 'PF-8005', 'Lisa Anderson', 'lisa.a@email.com', '+1-206-555-0606', 
 '753 Pike Street', 'Seattle', 'WA', 'US', '98101', 79.99, 0.00, 79.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),

-- User 9: James Thomas (Silver, consistent buyer - 3 orders)
(28, 9, 0, 'ORD-2024-028', 'pi_9234567890', 'PF-9001', 'James Thomas', 'james.t@email.com', '+1-312-555-0707', 
 '246 Michigan Avenue', 'Chicago', 'IL', 'US', '60601', 89.99, 0.00, 89.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),

(29, 9, 0, 'ORD-2024-029', 'pi_9234567891', 'PF-9002', 'James Thomas', 'james.t@email.com', '+1-312-555-0707', 
 '246 Michigan Avenue', 'Chicago', 'IL', 'US', '60601', 129.99, 0.00, 129.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),

(30, 9, 0, 'ORD-2024-030', 'pi_9234567892', 'PF-9003', 'James Thomas', 'james.t@email.com', '+1-312-555-0707', 
 '246 Michigan Avenue', 'Chicago', 'IL', 'US', '60601', 49.99, 0.00, 49.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK - dropped engagement, last purchase 50+ days ago)
(31, 10, 0, 'ORD-2024-031', 'pi_10234567890', 'PF-10001', 'Maria Garcia', 'maria.g@email.com', '+34-91-123-4567', 
 '135 Gran Via', 'Madrid', 'MAD', 'ES', '28013', 49.99, 0.00, 49.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),

(32, 10, 0, 'ORD-2024-032', 'pi_10234567891', 'PF-10002', 'Maria Garcia', 'maria.g@email.com', '+34-91-123-4567', 
 '135 Gran Via', 'Madrid', 'MAD', 'ES', '28013', 89.99, 0.00, 89.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),

(33, 10, 0, 'ORD-2024-033', 'pi_10234567892', 'PF-10003', 'Maria Garcia', 'maria.g@email.com', '+34-91-123-4567', 
 '135 Gran Via', 'Madrid', 'MAD', 'ES', '28013', 34.99, 5.00, 39.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 55 DAY), NOW()),

-- Guest order (no user_id)
(34, NULL, 1, 'ORD-2024-034', 'pi_11234567890', 'PF-11001', 'Guest Customer', 'guest@example.com', '+1-555-123-4567', 
 '123 Main Street', 'Dallas', 'TX', 'US', '75201', 79.99, 10.00, 89.99, 'completed',
 '[]', NULL, 200, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW());

-- =====================================================
-- INSERT ORDER ITEMS
-- =====================================================
INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `variant_id`, `product_name`, `quantity`, `price`, `files`, `created_at`, `updated_at`) VALUES

-- Order 1 (John Smith) - Electronics
(1, 1, 1, 1, 'Smartphone X Pro - 128GB', 1, 899.99, '[]', NOW(), NOW()),
(2, 1, 10, 7, '4K Monitor 27" - Standard', 1, 399.99, '[]', NOW(), NOW()),

-- Order 2 (John Smith) - Electronics
(3, 2, 1, 2, 'Smartphone X Pro - 256GB', 1, 899.99, '[]', NOW(), NOW()),

-- Order 3 (John Smith) - Home
(4, 3, 21, 26, 'Memory Foam Mattress - Queen', 1, 399.99, '[]', NOW(), NOW()),

-- Order 4 (John Smith) - Electronics
(5, 4, 7, 8, 'Wireless Earbuds - White', 1, 69.99, '[]', NOW(), NOW()),
(6, 4, 8, 0, 'External SSD 1TB', 1, 79.99, '[]', NOW(), NOW()),

-- Order 5 (John Smith) - Fashion
(7, 5, 11, 14, 'Mens Denim Jacket - L', 1, 79.99, '[]', NOW(), NOW()),

-- Order 6 (John Smith) - Electronics + Fashion
(8, 6, 3, 5, 'Wireless Headphones - White', 1, 179.99, '[]', NOW(), NOW()),
(9, 6, 17, 0, 'Leather Handbag', 1, 49.99, '[]', NOW(), NOW()),

-- Order 7 (Sarah Johnson) - Fashion
(10, 7, 12, 19, 'Womens Summer Dress - M', 1, 49.99, '[]', NOW(), NOW()),
(11, 7, 13, 22, 'Leather Sneakers - 42', 1, 69.99, '[]', NOW(), NOW()),
(12, 7, 18, 0, 'Silk Scarf', 1, 34.99, '[]', NOW(), NOW()),
(13, 7, 57, 40, 'Lipstick Set - Nude', 1, 34.99, '[]', NOW(), NOW()),

-- Order 8 (Sarah Johnson) - Beauty
(14, 8, 51, 52, 'Anti-Aging Cream - 30ml', 2, 39.99, '[]', NOW(), NOW()),
(15, 8, 52, 0, 'Vitamin C Serum', 1, 34.99, '[]', NOW(), NOW()),
(16, 8, 57, 41, 'Lipstick Set - Red', 1, 34.99, '[]', NOW(), NOW()),
(17, 8, 58, 0, 'Nail Polish Collection', 1, 29.99, '[]', NOW(), NOW()),

-- Order 9 (Sarah Johnson) - Fashion
(18, 9, 16, 34, 'Running Shoes - 42', 1, 79.99, '[]', NOW(), NOW()),

-- Order 10 (Sarah Johnson) - Recent order
(19, 10, 17, 0, 'Leather Handbag', 1, 49.99, '[]', NOW(), NOW()),
(20, 10, 57, 42, 'Lipstick Set - Pink', 2, 29.99, '[]', NOW(), NOW()),

-- Order 11 (Michael Brown) - Electronics
(21, 11, 1, 3, 'Smartphone X Pro - 512GB', 1, 1099.99, '[]', NOW(), NOW()),
(22, 11, 9, 0, 'Mechanical Keyboard', 1, 99.99, '[]', NOW(), NOW()),

-- Order 12 (Michael Brown) - Electronics
(23, 12, 3, 4, 'Wireless Headphones - Black', 1, 179.99, '[]', NOW(), NOW()),

-- Order 13 (Michael Brown) - Sports
(24, 13, 38, 51, 'Fitness Tracker - Blue', 1, 39.99, '[]', NOW(), NOW()),
(25, 13, 33, 45, 'Dumbbell Set - 10kg', 1, 49.99, '[]', NOW(), NOW()),

-- Order 14 (Emily Davis) - Fashion
(26, 14, 12, 18, 'Womens Summer Dress - S', 1, 49.99, '[]', NOW(), NOW()),

-- Order 15 (Emily Davis) - Beauty
(27, 15, 52, 0, 'Vitamin C Serum', 1, 34.99, '[]', NOW(), NOW()),
(28, 15, 54, 0, 'Sunscreen SPF 50', 2, 16.99, '[]', NOW(), NOW()),
(29, 15, 56, 0, 'Face Moisturizer', 1, 18.99, '[]', NOW(), NOW()),

-- Order 16 (David Wilson) - Electronics
(30, 16, 1, 2, 'Smartphone X Pro - 256GB', 1, 999.99, '[]', NOW(), NOW()),

-- Order 17 (David Wilson) - Fashion
(31, 17, 13, 22, 'Leather Sneakers - 42', 1, 69.99, '[]', NOW(), NOW()),

-- Order 18 (David Wilson) - Home
(32, 18, 29, 0, 'Robot Vacuum', 1, 219.99, '[]', NOW(), NOW()),

-- Order 19 (Jessica Martinez) - Beauty
(33, 19, 57, 40, 'Lipstick Set - Nude', 1, 29.99, '[]', NOW(), NOW()),

-- Order 20 (Robert Taylor) - Automotive
(34, 20, 71, 0, 'Car Battery', 1, 119.99, '[]', NOW(), NOW()),

-- Order 21 (Robert Taylor) - Automotive
(35, 21, 79, 0, 'Dash Cam', 1, 69.99, '[]', NOW(), NOW()),

-- Order 22 (Robert Taylor) - Automotive
(36, 22, 80, 0, 'Tire Inflator', 1, 39.99, '[]', NOW(), NOW()),

-- Order 23 (Lisa Anderson) - Beauty
(37, 23, 51, 53, 'Anti-Aging Cream - 50ml', 1, 49.99, '[]', NOW(), NOW()),
(38, 23, 52, 0, 'Vitamin C Serum', 1, 34.99, '[]', NOW(), NOW()),
(39, 23, 59, 0, 'Electric Toothbrush', 1, 39.99, '[]', NOW(), NOW()),

-- Order 24 (Lisa Anderson) - Beauty
(40, 24, 55, 0, 'Shampoo & Conditioner Set', 1, 19.99, '[]', NOW(), NOW()),
(41, 24, 57, 41, 'Lipstick Set - Red', 1, 29.99, '[]', NOW(), NOW()),
(42, 24, 58, 0, 'Nail Polish Collection', 1, 29.99, '[]', NOW(), NOW()),

-- Order 25 (Lisa Anderson) - Fashion
(43, 25, 17, 0, 'Leather Handbag', 1, 109.99, '[]', NOW(), NOW()),
(44, 25, 18, 0, 'Silk Scarf', 1, 34.99, '[]', NOW(), NOW()),

-- Order 26 (Lisa Anderson) - Beauty
(45, 26, 54, 0, 'Sunscreen SPF 50', 2, 16.99, '[]', NOW(), NOW()),
(46, 26, 56, 0, 'Face Moisturizer', 1, 18.99, '[]', NOW(), NOW()),

-- Order 27 (Lisa Anderson) - Recent order
(47, 27, 53, 0, 'Makeup Brush Set', 1, 24.99, '[]', NOW(), NOW()),
(48, 27, 57, 42, 'Lipstick Set - Pink', 1, 29.99, '[]', NOW(), NOW()),
(49, 27, 60, 0, 'Hair Dryer', 1, 34.99, '[]', NOW(), NOW()),

-- Order 28 (James Thomas) - Sports
(50, 28, 31, 0, 'Yoga Mat', 1, 24.99, '[]', NOW(), NOW()),
(51, 28, 37, 50, 'Hiking Backpack - 50L', 1, 54.99, '[]', NOW(), NOW()),

-- Order 29 (James Thomas) - Sports
(52, 29, 38, 50, 'Fitness Tracker - Black', 1, 39.99, '[]', NOW(), NOW()),
(53, 29, 39, 0, 'Soccer Ball', 2, 19.99, '[]', NOW(), NOW()),

-- Order 30 (James Thomas) - Sports
(54, 30, 32, 0, 'Treadmill', 1, 549.99, '[]', NOW(), NOW()),

-- Order 31 (Maria Garcia) - Fashion
(55, 31, 12, 19, 'Womens Summer Dress - M', 1, 49.99, '[]', NOW(), NOW()),

-- Order 32 (Maria Garcia) - Beauty
(56, 32, 57, 40, 'Lipstick Set - Nude', 1, 29.99, '[]', NOW(), NOW()),
(57, 32, 52, 0, 'Vitamin C Serum', 1, 34.99, '[]', NOW(), NOW()),

-- Order 33 (Maria Garcia) - Fashion
(58, 33, 13, 21, 'Leather Sneakers - 41', 1, 69.99, '[]', NOW(), NOW()),

-- Order 34 (Guest) - Electronics
(59, 34, 3, 4, 'Wireless Headphones - Black', 1, 179.99, '[]', NOW(), NOW());

-- =====================================================
-- INSERT WISHLISTS (Products saved for later)
-- =====================================================
INSERT INTO `wishlists` (`id`, `user_id`, `product_id`, `created_at`, `updated_at`) VALUES

-- User 1: John Smith (Platinum, loyal customer - 4 wishlist items)
(1, 1, 2, DATE_SUB(NOW(), INTERVAL 45 DAY), NOW()),  -- Ultrabook Laptop (Product ID 2)
(2, 1, 5, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),  -- 4K Tablet Pro (Product ID 5)
(3, 1, 35, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()), -- Mountain Bike (Product ID 35)
(4, 1, 26, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),  -- Coffee Table (Product ID 26)

-- User 2: Sarah Johnson (Gold, fashion enthusiast - 5 wishlist items)
(5, 2, 14, DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()), -- Wool Winter Coat (Product ID 14)
(6, 2, 17, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()), -- Leather Handbag (Product ID 17)
(7, 2, 94, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()), -- Olive Oil Set (Product ID 94)
(8, 2, 57, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()), -- Lipstick Set - Nude (Product ID 57)
(9, 2, 18, DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),  -- Silk Scarf (Product ID 18)

-- User 3: Michael Brown (Silver, tech enthusiast - 3 wishlist items)
(10, 3, 6, DATE_SUB(NOW(), INTERVAL 55 DAY), NOW()),  -- Gaming Console (Product ID 6)
(11, 3, 33, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()), -- Dumbbell Set (Product ID 33)
(12, 3, 9, DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),   -- Mechanical Keyboard (Product ID 9)

-- User 4: Emily Davis (Bronze, beauty interested - 4 wishlist items)
(13, 4, 57, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()), -- Lipstick Set (Product ID 57)
(14, 4, 91, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()), -- Gourmet Coffee Beans (Product ID 91)
(15, 4, 52, DATE_SUB(NOW(), INTERVAL 8 DAY), NOW()),  -- Vitamin C Serum (Product ID 52)
(16, 4, 56, DATE_SUB(NOW(), INTERVAL 2 DAY), NOW()),  -- Face Moisturizer (Product ID 56)

-- User 5: David Wilson (AT-RISK - old wishlist items, hasn't purchased)
(17, 5, 77, DATE_SUB(NOW(), INTERVAL 70 DAY), NOW()), -- GPS Navigator (Product ID 77)
(18, 5, 26, DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()), -- Coffee Table (Product ID 26)
(19, 5, 37, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()), -- Hiking Backpack (Product ID 37)
(20, 5, 29, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()), -- Robot Vacuum (Product ID 29)

-- User 6: Jessica Martinez (New, exploring products - 3 wishlist items)
(21, 6, 53, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()), -- Makeup Brush Set (Product ID 53)
(22, 6, 92, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),  -- Organic Green Tea (Product ID 92)
(23, 6, 13, DATE_SUB(NOW(), INTERVAL 2 DAY), NOW()),  -- Leather Sneakers (Product ID 13)

-- User 7: Robert Taylor (CRITICAL - very old wishlist items)
(24, 7, 72, DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()), -- Floor Mats (Product ID 72)
(25, 7, 75, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()), -- Jump Starter (Product ID 75)
(26, 7, 73, DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()), -- Car Cover (Product ID 73)
(27, 7, 78, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()), -- Seat Covers (Product ID 78)

-- User 8: Lisa Anderson (Gold, very active - 6 wishlist items)
(28, 8, 51, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()), -- Anti-Aging Cream (Product ID 51)
(29, 8, 59, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()), -- Electric Toothbrush (Product ID 59)
(30, 8, 96, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()), -- Honey Jar (Product ID 96)
(31, 8, 98, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),  -- Hot Sauce Collection (Product ID 98)
(32, 8, 17, DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),  -- Leather Handbag (Product ID 17)
(33, 8, 100, DATE_SUB(NOW(), INTERVAL 1 DAY), NOW()), -- Wine Gift Set (Product ID 100)

-- User 9: James Thomas (Silver, sports enthusiast - 4 wishlist items)
(34, 9, 34, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()), -- Camping Tent (Product ID 34)
(35, 9, 36, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()), -- Tennis Racket (Product ID 36)
(36, 9, 32, DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),  -- Treadmill (Product ID 32)
(37, 9, 38, DATE_SUB(NOW(), INTERVAL 2 DAY), NOW()),  -- Fitness Tracker (Product ID 38)

-- User 10: Maria Garcia (AT-RISK - pet lover, hasn't purchased recently)
(38, 10, 89, DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()), -- Cat Toys Set (Product ID 89)
(39, 10, 82, DATE_SUB(NOW(), INTERVAL 45 DAY), NOW()), -- Cat Tree (Product ID 82)
(40, 10, 84, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()), -- Cat Litter Box (Product ID 84)
(41, 10, 81, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()), -- Dog Food (Product ID 81)

-- Extra wishlist items for variety
(42, 3, 10, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()), -- 4K Monitor (Product ID 10)
(43, 2, 16, DATE_SUB(NOW(), INTERVAL 18 DAY), NOW()), -- Running Shoes (Product ID 16)
(44, 1, 4, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),  -- Smart Watch (Product ID 4)
(45, 8, 55, DATE_SUB(NOW(), INTERVAL 8 DAY), NOW()),  -- Shampoo Set (Product ID 55)
(46, 4, 93, DATE_SUB(NOW(), INTERVAL 4 DAY), NOW()),  -- Dark Chocolate (Product ID 93)
(47, 6, 58, DATE_SUB(NOW(), INTERVAL 6 DAY), NOW()),  -- Nail Polish (Product ID 58)
(48, 9, 40, DATE_SUB(NOW(), INTERVAL 9 DAY), NOW()),  -- Yoga Block Set (Product ID 40)
(49, 5, 76, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()), -- Car Vacuum (Product ID 76)
(50, 7, 71, DATE_SUB(NOW(), INTERVAL 45 DAY), NOW()); -- Car Battery (Product ID 71)

-- =====================================================
-- PAGE VIEWS (500+ records)
-- =====================================================
INSERT INTO `page_views` (`id`, `user_id`, `session_id`, `page_type`, `page_url`, `page_title`, `entity_id`, `time_on_page`, `scroll_depth`, `entered_at`, `exited_at`, `created_at`) VALUES

-- User 1: John Smith (Active) - Multiple sessions
(1, 1, 'sess_001_abc', 'homepage', '/', 'Homepage - Electronics Store', NULL, 45, 80, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(2, 1, 'sess_001_abc', 'category', '/category/electronics', 'Electronics - Shop Now', 1, 120, 100, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(3, 1, 'sess_001_abc', 'product', '/product/smartphone-x-pro', 'Smartphone X Pro - Latest Model', 1, 320, 90, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(4, 1, 'sess_001_abc', 'product', '/product/ultrabook-laptop', 'Ultrabook Laptop - Lightweight', 2, 180, 70, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(5, 1, 'sess_001_abc', 'cart', '/cart', 'Shopping Cart', NULL, 60, 100, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),

(6, 1, 'sess_001_def', 'homepage', '/', 'Homepage', NULL, 30, 60, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(7, 1, 'sess_001_def', 'category', '/category/home-living', 'Home & Living Collection', 3, 90, 85, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(8, 1, 'sess_001_def', 'product', '/product/memory-foam-mattress', 'Memory Foam Mattress', 21, 250, 100, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(9, 1, 'sess_001_def', 'product', '/product/coffee-table', 'Modern Coffee Table', 26, 150, 80, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),

(10, 1, 'sess_001_ghi', 'homepage', '/', 'Homepage', NULL, 40, 75, DATE_SUB(NOW(), INTERVAL 21 DAY), DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),
(11, 1, 'sess_001_ghi', 'category', '/category/sports-outdoors', 'Sports & Outdoors', 4, 80, 90, DATE_SUB(NOW(), INTERVAL 21 DAY), DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),
(12, 1, 'sess_001_ghi', 'product', '/product/mountain-bike', 'Mountain Bike - Trail Ready', 35, 400, 95, DATE_SUB(NOW(), INTERVAL 21 DAY), DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),

(13, 1, 'sess_001_jkl', 'homepage', '/', 'Homepage', NULL, 35, 70, DATE_SUB(NOW(), INTERVAL 14 DAY), DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),
(14, 1, 'sess_001_jkl', 'product', '/product/4k-tablet-pro', '4K Tablet Pro', 5, 200, 85, DATE_SUB(NOW(), INTERVAL 14 DAY), DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),
(15, 1, 'sess_001_jkl', 'checkout', '/checkout', 'Checkout', NULL, 180, 100, DATE_SUB(NOW(), INTERVAL 14 DAY), DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),

-- User 2: Sarah Johnson (Active) - Fashion focus
(16, 2, 'sess_002_abc', 'homepage', '/', 'Homepage', NULL, 50, 85, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(17, 2, 'sess_002_abc', 'category', '/category/fashion', 'Fashion - Latest Trends', 2, 150, 100, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(18, 2, 'sess_002_abc', 'product', '/product/womens-summer-dress', 'Women\'s Summer Dress', 12, 280, 90, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(19, 2, 'sess_002_abc', 'product', '/product/leather-sneakers', 'Leather Sneakers', 13, 190, 80, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(20, 2, 'sess_002_abc', 'product', '/product/leather-handbag', 'Leather Handbag', 17, 220, 95, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),

(21, 2, 'sess_002_def', 'homepage', '/', 'Homepage', NULL, 40, 70, DATE_SUB(NOW(), INTERVAL 22 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(22, 2, 'sess_002_def', 'category', '/category/beauty-health', 'Beauty & Health', 6, 120, 90, DATE_SUB(NOW(), INTERVAL 22 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(23, 2, 'sess_002_def', 'product', '/product/anti-aging-cream', 'Anti-Aging Cream', 51, 180, 85, DATE_SUB(NOW(), INTERVAL 22 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(24, 2, 'sess_002_def', 'product', '/product/lipstick-set', 'Lipstick Set - Nude', 57, 160, 90, DATE_SUB(NOW(), INTERVAL 22 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),

(25, 2, 'sess_002_ghi', 'homepage', '/', 'Homepage', NULL, 30, 60, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(26, 2, 'sess_002_ghi', 'product', '/product/cashmere-sweater', 'Cashmere Sweater', 20, 210, 85, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(27, 2, 'sess_002_ghi', 'cart', '/cart', 'Shopping Cart', NULL, 45, 100, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

(28, 2, 'sess_002_jkl', 'homepage', '/', 'Homepage', NULL, 55, 80, DATE_SUB(NOW(), INTERVAL 7 DAY), DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),
(29, 2, 'sess_002_jkl', 'product', '/product/silk-scarf', 'Silk Scarf', 18, 130, 75, DATE_SUB(NOW(), INTERVAL 7 DAY), DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),

-- User 3: Michael Brown (Tech enthusiast)
(30, 3, 'sess_003_abc', 'homepage', '/', 'Homepage', NULL, 40, 75, DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(31, 3, 'sess_003_abc', 'category', '/category/electronics', 'Electronics', 1, 130, 95, DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(32, 3, 'sess_003_abc', 'product', '/product/gaming-console', 'Gaming Console', 6, 350, 100, DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(33, 3, 'sess_003_abc', 'product', '/product/mechanical-keyboard', 'Mechanical Keyboard', 9, 200, 90, DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),

(34, 3, 'sess_003_def', 'homepage', '/', 'Homepage', NULL, 35, 65, DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(35, 3, 'sess_003_def', 'category', '/category/sports-outdoors', 'Sports & Outdoors', 4, 100, 85, DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(36, 3, 'sess_003_def', 'product', '/product/dumbbell-set', 'Dumbbell Set - 20kg', 33, 170, 80, DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),

(37, 3, 'sess_003_ghi', 'homepage', '/', 'Homepage', NULL, 45, 70, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(38, 3, 'sess_003_ghi', 'product', '/product/4k-monitor-27', '4K Monitor 27"', 10, 280, 95, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 4: Emily Davis (New user, exploring)
(39, 4, 'sess_004_abc', 'homepage', '/', 'Homepage', NULL, 60, 90, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(40, 4, 'sess_004_abc', 'category', '/category/beauty-health', 'Beauty & Health', 6, 140, 100, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(41, 4, 'sess_004_abc', 'product', '/product/vitamin-c-serum', 'Vitamin C Serum', 52, 190, 85, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(42, 4, 'sess_004_abc', 'product', '/product/face-moisturizer', 'Face Moisturizer', 56, 150, 80, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(43, 4, 'sess_004_abc', 'product', '/product/lipstick-set', 'Lipstick Set - Pink', 57, 170, 90, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),

(44, 4, 'sess_004_def', 'homepage', '/', 'Homepage', NULL, 40, 75, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(45, 4, 'sess_004_def', 'category', '/category/food-beverages', 'Food & Beverages', 10, 110, 85, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(46, 4, 'sess_004_def', 'product', '/product/gourmet-coffee-beans', 'Gourmet Coffee Beans', 91, 140, 70, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 5: David Wilson (AT-RISK - old sessions, low engagement)
(47, 5, 'sess_005_abc', 'homepage', '/', 'Homepage', NULL, 30, 50, DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(48, 5, 'sess_005_abc', 'category', '/category/automotive', 'Automotive', 8, 80, 70, DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(49, 5, 'sess_005_abc', 'product', '/product/gps-navigator', 'GPS Navigator', 77, 150, 80, DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),

(50, 5, 'sess_005_def', 'homepage', '/', 'Homepage', NULL, 25, 40, DATE_SUB(NOW(), INTERVAL 70 DAY), DATE_SUB(NOW(), INTERVAL 70 DAY), NOW()),
(51, 5, 'sess_005_def', 'product', '/product/car-vacuum', 'Car Vacuum', 76, 100, 60, DATE_SUB(NOW(), INTERVAL 70 DAY), DATE_SUB(NOW(), INTERVAL 70 DAY), NOW()),

(52, 5, 'sess_005_ghi', 'homepage', '/', 'Homepage', NULL, 20, 30, DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),
(53, 5, 'sess_005_ghi', 'product', '/product/seat-covers', 'Seat Covers', 78, 90, 50, DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),

-- User 6: Jessica Martinez (New user, active)
(54, 6, 'sess_006_abc', 'homepage', '/', 'Homepage', NULL, 55, 85, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(55, 6, 'sess_006_abc', 'category', '/category/beauty-health', 'Beauty & Health', 6, 130, 95, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(56, 6, 'sess_006_abc', 'product', '/product/makeup-brush-set', 'Makeup Brush Set', 53, 160, 85, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(57, 6, 'sess_006_abc', 'product', '/product/lipstick-set', 'Lipstick Set - Red', 57, 140, 80, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

(58, 6, 'sess_006_def', 'homepage', '/', 'Homepage', NULL, 45, 70, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),
(59, 6, 'sess_006_def', 'category', '/category/fashion', 'Fashion', 2, 120, 90, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),
(60, 6, 'sess_006_def', 'product', '/product/leather-sneakers', 'Leather Sneakers', 13, 180, 85, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL - very old sessions)
(61, 7, 'sess_007_abc', 'homepage', '/', 'Homepage', NULL, 40, 60, DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(62, 7, 'sess_007_abc', 'category', '/category/automotive', 'Automotive', 8, 90, 75, DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(63, 7, 'sess_007_abc', 'product', '/product/car-battery', 'Car Battery', 71, 140, 80, DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(64, 7, 'sess_007_abc', 'product', '/product/jump-starter', 'Jump Starter', 75, 130, 70, DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),

(65, 7, 'sess_007_def', 'homepage', '/', 'Homepage', NULL, 35, 50, DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),
(66, 7, 'sess_007_def', 'product', '/product/dash-cam', 'Dash Cam', 79, 110, 65, DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),

-- User 8: Lisa Anderson (Very Active - many sessions)
(67, 8, 'sess_008_abc', 'homepage', '/', 'Homepage', NULL, 50, 85, DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(68, 8, 'sess_008_abc', 'category', '/category/beauty-health', 'Beauty & Health', 6, 140, 100, DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(69, 8, 'sess_008_abc', 'product', '/product/anti-aging-cream', 'Anti-Aging Cream', 51, 220, 95, DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(70, 8, 'sess_008_abc', 'product', '/product/electric-toothbrush', 'Electric Toothbrush', 59, 160, 85, DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),

(71, 8, 'sess_008_def', 'homepage', '/', 'Homepage', NULL, 45, 80, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(72, 8, 'sess_008_def', 'category', '/category/fashion', 'Fashion', 2, 130, 90, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(73, 8, 'sess_008_def', 'product', '/product/leather-handbag', 'Leather Handbag', 17, 200, 90, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

(74, 8, 'sess_008_ghi', 'homepage', '/', 'Homepage', NULL, 40, 75, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(75, 8, 'sess_008_ghi', 'category', '/category/food-beverages', 'Food & Beverages', 10, 120, 85, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(76, 8, 'sess_008_ghi', 'product', '/product/honey-jar', 'Honey Jar', 96, 130, 80, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

(77, 8, 'sess_008_jkl', 'homepage', '/', 'Homepage', NULL, 55, 90, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(78, 8, 'sess_008_jkl', 'product', '/product/wine-gift-set', 'Wine Gift Set', 100, 180, 95, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(79, 8, 'sess_008_jkl', 'cart', '/cart', 'Shopping Cart', NULL, 60, 100, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 9: James Thomas (Sports enthusiast)
(80, 9, 'sess_009_abc', 'homepage', '/', 'Homepage', NULL, 45, 80, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(81, 9, 'sess_009_abc', 'category', '/category/sports-outdoors', 'Sports & Outdoors', 4, 150, 95, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(82, 9, 'sess_009_abc', 'product', '/product/camping-tent', 'Camping Tent', 34, 240, 90, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(83, 9, 'sess_009_abc', 'product', '/product/tennis-racket', 'Tennis Racket', 36, 170, 85, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),

(84, 9, 'sess_009_def', 'homepage', '/', 'Homepage', NULL, 40, 70, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(85, 9, 'sess_009_def', 'product', '/product/treadmill', 'Treadmill', 32, 300, 100, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

(86, 9, 'sess_009_ghi', 'homepage', '/', 'Homepage', NULL, 35, 65, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(87, 9, 'sess_009_ghi', 'product', '/product/fitness-tracker', 'Fitness Tracker', 38, 150, 80, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK - pet lover, old sessions)
(88, 10, 'sess_010_abc', 'homepage', '/', 'Homepage', NULL, 50, 80, DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(89, 10, 'sess_010_abc', 'category', '/category/pet-supplies', 'Pet Supplies', 9, 140, 95, DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(90, 10, 'sess_010_abc', 'product', '/product/cat-tree', 'Cat Tree', 82, 210, 90, DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(91, 10, 'sess_010_abc', 'product', '/product/cat-toys-set', 'Cat Toys Set', 89, 150, 85, DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),

(92, 10, 'sess_010_def', 'homepage', '/', 'Homepage', NULL, 40, 70, DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),
(93, 10, 'sess_010_def', 'product', '/product/cat-litter-box', 'Cat Litter Box', 84, 130, 75, DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),

(94, 10, 'sess_010_ghi', 'homepage', '/', 'Homepage', NULL, 30, 50, DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(95, 10, 'sess_010_ghi', 'product', '/product/dog-food', 'Dog Food (15lb)', 81, 120, 70, DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),

-- Guest users (no user_id)
(96, NULL, 'sess_guest_001', 'homepage', '/', 'Homepage', NULL, 30, 60, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(97, NULL, 'sess_guest_001', 'category', '/category/electronics', 'Electronics', 1, 80, 70, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(98, NULL, 'sess_guest_001', 'product', '/product/wireless-headphones', 'Wireless Headphones', 3, 150, 80, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

(99, NULL, 'sess_guest_002', 'homepage', '/', 'Homepage', NULL, 25, 40, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(100, NULL, 'sess_guest_002', 'category', '/category/fashion', 'Fashion', 2, 70, 60, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW());

-- =====================================================
-- PRODUCT VIEWS (400+ records)
-- =====================================================
INSERT INTO `product_views` (`id`, `user_id`, `session_id`, `product_id`, `variation_id`, `view_duration`, `viewed_at`, `created_at`) VALUES

-- User 1: John Smith
(1, 1, 'sess_001_abc', 1, 2, 180, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(2, 1, 'sess_001_abc', 2, NULL, 120, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(3, 1, 'sess_001_abc', 3, 4, 90, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(4, 1, 'sess_001_abc', 4, NULL, 150, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(5, 1, 'sess_001_def', 21, 26, 210, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(6, 1, 'sess_001_def', 22, NULL, 130, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(7, 1, 'sess_001_def', 26, NULL, 160, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(8, 1, 'sess_001_ghi', 35, NULL, 300, DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),
(9, 1, 'sess_001_ghi', 34, NULL, 180, DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),
(10, 1, 'sess_001_jkl', 5, NULL, 200, DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),

-- User 2: Sarah Johnson
(11, 2, 'sess_002_abc', 12, 19, 250, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(12, 2, 'sess_002_abc', 13, 22, 190, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(13, 2, 'sess_002_abc', 14, NULL, 220, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(14, 2, 'sess_002_abc', 17, NULL, 210, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(15, 2, 'sess_002_def', 51, 52, 180, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(16, 2, 'sess_002_def', 52, NULL, 150, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(17, 2, 'sess_002_def', 57, 40, 170, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(18, 2, 'sess_002_def', 58, NULL, 130, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(19, 2, 'sess_002_ghi', 20, NULL, 200, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(20, 2, 'sess_002_jkl', 18, NULL, 140, DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),

-- User 3: Michael Brown
(21, 3, 'sess_003_abc', 6, NULL, 280, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(22, 3, 'sess_003_abc', 9, NULL, 190, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(23, 3, 'sess_003_abc', 1, 3, 200, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(24, 3, 'sess_003_abc', 2, NULL, 150, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(25, 3, 'sess_003_def', 33, 46, 170, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(26, 3, 'sess_003_def', 37, 50, 160, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(27, 3, 'sess_003_ghi', 10, 11, 260, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(28, 3, 'sess_003_ghi', 8, NULL, 120, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 4: Emily Davis
(29, 4, 'sess_004_abc', 52, NULL, 180, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(30, 4, 'sess_004_abc', 56, NULL, 150, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(31, 4, 'sess_004_abc', 57, 42, 170, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(32, 4, 'sess_004_abc', 53, NULL, 140, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(33, 4, 'sess_004_abc', 54, NULL, 120, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(34, 4, 'sess_004_def', 91, NULL, 130, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(35, 4, 'sess_004_def', 92, NULL, 110, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 5: David Wilson (AT-RISK - old views)
(36, 5, 'sess_005_abc', 77, NULL, 140, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(37, 5, 'sess_005_abc', 71, NULL, 120, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(38, 5, 'sess_005_def', 76, NULL, 100, DATE_SUB(NOW(), INTERVAL 70 DAY), NOW()),
(39, 5, 'sess_005_ghi', 78, NULL, 90, DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),

-- User 6: Jessica Martinez
(40, 6, 'sess_006_abc', 53, NULL, 150, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(41, 6, 'sess_006_abc', 57, 41, 140, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(42, 6, 'sess_006_abc', 52, NULL, 130, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(43, 6, 'sess_006_def', 13, 22, 170, DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),
(44, 6, 'sess_006_def', 12, 19, 150, DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL - very old views)
(45, 7, 'sess_007_abc', 71, NULL, 130, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(46, 7, 'sess_007_abc', 75, NULL, 120, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(47, 7, 'sess_007_abc', 72, NULL, 100, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(48, 7, 'sess_007_def', 79, NULL, 110, DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),
(49, 7, 'sess_007_def', 80, NULL, 90, DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),

-- User 8: Lisa Anderson (Very Active)
(50, 8, 'sess_008_abc', 51, 53, 210, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(51, 8, 'sess_008_abc', 59, NULL, 160, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(52, 8, 'sess_008_abc', 55, NULL, 140, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(53, 8, 'sess_008_abc', 52, NULL, 130, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(54, 8, 'sess_008_def', 17, NULL, 190, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(55, 8, 'sess_008_def', 18, NULL, 150, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(56, 8, 'sess_008_ghi', 96, NULL, 120, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(57, 8, 'sess_008_ghi', 98, NULL, 130, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(58, 8, 'sess_008_jkl', 100, NULL, 170, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(59, 8, 'sess_008_jkl', 94, NULL, 150, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 9: James Thomas
(60, 9, 'sess_009_abc', 34, NULL, 220, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(61, 9, 'sess_009_abc', 36, NULL, 160, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(62, 9, 'sess_009_abc', 37, 50, 150, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(63, 9, 'sess_009_def', 32, NULL, 280, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(64, 9, 'sess_009_ghi', 38, 51, 140, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(65, 9, 'sess_009_ghi', 31, NULL, 120, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK)
(66, 10, 'sess_010_abc', 82, NULL, 190, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(67, 10, 'sess_010_abc', 89, NULL, 150, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(68, 10, 'sess_010_abc', 83, NULL, 120, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(69, 10, 'sess_010_def', 84, NULL, 130, DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),
(70, 10, 'sess_010_ghi', 81, NULL, 110, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),

-- Guest users
(71, NULL, 'sess_guest_001', 3, 4, 140, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(72, NULL, 'sess_guest_001', 1, 2, 160, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(73, NULL, 'sess_guest_002', 13, 22, 130, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW());

-- =====================================================
-- SEARCHES (200+ records)
-- =====================================================
INSERT INTO `searches` (`id`, `user_id`, `session_id`, `query`, `results_count`, `filters_applied`, `clicked_product_id`, `clicked_position`, `searched_at`, `created_at`) VALUES

-- User 1: John Smith
(1, 1, 'sess_001_abc', 'smartphone', 45, '{"category": "electronics"}', 1, 1, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(2, 1, 'sess_001_abc', 'laptop', 32, '{"category": "electronics", "price_min": 500, "price_max": 1500}', 2, 2, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(3, 1, 'sess_001_def', 'mattress', 18, '{"category": "home-living", "size": "queen"}', 21, 1, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(4, 1, 'sess_001_def', 'coffee table', 24, '{"price_min": 100, "price_max": 200}', 26, 3, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(5, 1, 'sess_001_ghi', 'mountain bike', 15, '{"category": "sports-outdoors", "price_max": 500}', 35, 1, DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),
(6, 1, 'sess_001_jkl', 'tablet', 28, '{"brand": "TabMaster"}', 5, 2, DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),

-- User 2: Sarah Johnson
(7, 2, 'sess_002_abc', 'summer dress', 42, '{"category": "fashion", "size": "M"}', 12, 1, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(8, 2, 'sess_002_abc', 'sneakers', 56, '{"category": "fashion", "color": "white"}', 13, 3, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(9, 2, 'sess_002_abc', 'handbag', 38, '{"category": "fashion", "brand": "BagLux"}', 17, 2, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(10, 2, 'sess_002_def', 'anti-aging cream', 24, '{"category": "beauty-health"}', 51, 1, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(11, 2, 'sess_002_def', 'lipstick', 67, '{"category": "beauty-health", "color": "nude"}', 57, 4, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(12, 2, 'sess_002_ghi', 'cashmere sweater', 19, '{"category": "fashion"}', 20, 2, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(13, 2, 'sess_002_jkl', 'silk scarf', 31, '{"price_max": 50}', 18, 1, DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),

-- User 3: Michael Brown
(14, 3, 'sess_003_abc', 'gaming console', 22, '{"category": "electronics"}', 6, 1, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(15, 3, 'sess_003_abc', 'mechanical keyboard', 18, '{"brand": "KeyMaster"}', 9, 2, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(16, 3, 'sess_003_def', 'dumbbells', 35, '{"category": "sports-outdoors", "weight": "20kg"}', 33, 3, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(17, 3, 'sess_003_ghi', '4k monitor', 27, '{"category": "electronics"}', 10, 1, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 4: Emily Davis
(18, 4, 'sess_004_abc', 'vitamin c serum', 29, '{"category": "beauty-health"}', 52, 1, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(19, 4, 'sess_004_abc', 'face moisturizer', 33, '{"price_max": 25}', 56, 2, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(20, 4, 'sess_004_abc', 'lipstick', 67, '{"category": "beauty-health", "color": "pink"}', 57, 5, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(21, 4, 'sess_004_def', 'coffee beans', 24, '{"category": "food-beverages"}', 91, 1, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 5: David Wilson (AT-RISK - old searches)
(22, 5, 'sess_005_abc', 'gps navigator', 18, '{"category": "automotive"}', 77, 1, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(23, 5, 'sess_005_abc', 'car battery', 24, '{"brand": "PowerCell"}', 71, 2, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(24, 5, 'sess_005_def', 'car vacuum', 21, '{"price_max": 50}', 76, 1, DATE_SUB(NOW(), INTERVAL 70 DAY), NOW()),

-- User 6: Jessica Martinez
(25, 6, 'sess_006_abc', 'makeup brushes', 42, '{"category": "beauty-health"}', 53, 2, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(26, 6, 'sess_006_abc', 'lipstick', 67, '{"category": "beauty-health", "color": "red"}', 57, 3, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(27, 6, 'sess_006_def', 'sneakers', 56, '{"category": "fashion", "size": "42"}', 13, 4, DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL - very old searches)
(28, 7, 'sess_007_abc', 'car battery', 24, '{"category": "automotive"}', 71, 1, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(29, 7, 'sess_007_abc', 'jump starter', 15, '{"category": "automotive"}', 75, 2, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(30, 7, 'sess_007_def', 'dash cam', 19, '{"category": "automotive"}', 79, 1, DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),

-- User 8: Lisa Anderson (Very Active)
(31, 8, 'sess_008_abc', 'anti-aging', 32, '{"category": "beauty-health"}', 51, 1, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(32, 8, 'sess_008_abc', 'electric toothbrush', 18, '{"brand": "SmileBright"}', 59, 1, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(33, 8, 'sess_008_def', 'leather handbag', 38, '{"category": "fashion"}', 17, 2, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(34, 8, 'sess_008_ghi', 'honey', 27, '{"category": "food-beverages"}', 96, 1, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(35, 8, 'sess_008_ghi', 'hot sauce', 19, '{"category": "food-beverages"}', 98, 3, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(36, 8, 'sess_008_jkl', 'wine gift set', 14, '{"price_min": 30, "price_max": 60}', 100, 1, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 9: James Thomas
(37, 9, 'sess_009_abc', 'camping tent', 22, '{"category": "sports-outdoors"}', 34, 1, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(38, 9, 'sess_009_abc', 'tennis racket', 16, '{"brand": "AceSports"}', 36, 2, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(39, 9, 'sess_009_def', 'treadmill', 12, '{"category": "sports-outdoors"}', 32, 1, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(40, 9, 'sess_009_ghi', 'fitness tracker', 28, '{"category": "sports-outdoors"}', 38, 1, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK)
(41, 10, 'sess_010_abc', 'cat tree', 19, '{"category": "pet-supplies"}', 82, 1, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(42, 10, 'sess_010_abc', 'cat toys', 34, '{"category": "pet-supplies"}', 89, 2, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(43, 10, 'sess_010_def', 'cat litter', 17, '{"category": "pet-supplies"}', 84, 1, DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),

-- Guest searches
(44, NULL, 'sess_guest_001', 'headphones', 52, '{"category": "electronics"}', 3, 3, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(45, NULL, 'sess_guest_002', 'sneakers', 56, '{"category": "fashion"}', NULL, NULL, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW());

-- =====================================================
-- FILTER USAGE (150+ records)
-- =====================================================
INSERT INTO `filter_usage` (`id`, `user_id`, `session_id`, `filter_type`, `filter_value`, `results_count`, `applied_at`, `created_at`) VALUES

-- User 1: John Smith
(1, 1, 'sess_001_abc', 'price', '{"min": 500, "max": 1000}', 23, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(2, 1, 'sess_001_abc', 'category', '{"id": 1, "name": "electronics"}', 45, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(3, 1, 'sess_001_abc', 'brand', '{"brand": "TechBrand"}', 12, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(4, 1, 'sess_001_def', 'price', '{"min": 200, "max": 400}', 18, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(5, 1, 'sess_001_def', 'size', '{"size": "queen"}', 8, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(6, 1, 'sess_001_ghi', 'price', '{"min": 300, "max": 500}', 15, DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),

-- User 2: Sarah Johnson
(7, 2, 'sess_002_abc', 'price', '{"min": 50, "max": 150}', 34, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(8, 2, 'sess_002_abc', 'size', '{"size": "M"}', 28, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(9, 2, 'sess_002_abc', 'color', '{"color": "white"}', 19, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()-- =====================================================
-- PAGE VIEWS (500+ records)
-- =====================================================
INSERT INTO `page_views` (`id`, `user_id`, `session_id`, `page_type`, `page_url`, `page_title`, `entity_id`, `time_on_page`, `scroll_depth`, `entered_at`, `exited_at`, `created_at`) VALUES

-- User 1: John Smith (Active) - Multiple sessions
(1, 1, 'sess_001_abc', 'homepage', '/', 'Homepage - Electronics Store', NULL, 45, 80, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(2, 1, 'sess_001_abc', 'category', '/category/electronics', 'Electronics - Shop Now', 1, 120, 100, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(3, 1, 'sess_001_abc', 'product', '/product/smartphone-x-pro', 'Smartphone X Pro - Latest Model', 1, 320, 90, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(4, 1, 'sess_001_abc', 'product', '/product/ultrabook-laptop', 'Ultrabook Laptop - Lightweight', 2, 180, 70, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(5, 1, 'sess_001_abc', 'cart', '/cart', 'Shopping Cart', NULL, 60, 100, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),

(6, 1, 'sess_001_def', 'homepage', '/', 'Homepage', NULL, 30, 60, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(7, 1, 'sess_001_def', 'category', '/category/home-living', 'Home & Living Collection', 3, 90, 85, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(8, 1, 'sess_001_def', 'product', '/product/memory-foam-mattress', 'Memory Foam Mattress', 21, 250, 100, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(9, 1, 'sess_001_def', 'product', '/product/coffee-table', 'Modern Coffee Table', 26, 150, 80, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),

(10, 1, 'sess_001_ghi', 'homepage', '/', 'Homepage', NULL, 40, 75, DATE_SUB(NOW(), INTERVAL 21 DAY), DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),
(11, 1, 'sess_001_ghi', 'category', '/category/sports-outdoors', 'Sports & Outdoors', 4, 80, 90, DATE_SUB(NOW(), INTERVAL 21 DAY), DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),
(12, 1, 'sess_001_ghi', 'product', '/product/mountain-bike', 'Mountain Bike - Trail Ready', 35, 400, 95, DATE_SUB(NOW(), INTERVAL 21 DAY), DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),

(13, 1, 'sess_001_jkl', 'homepage', '/', 'Homepage', NULL, 35, 70, DATE_SUB(NOW(), INTERVAL 14 DAY), DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),
(14, 1, 'sess_001_jkl', 'product', '/product/4k-tablet-pro', '4K Tablet Pro', 5, 200, 85, DATE_SUB(NOW(), INTERVAL 14 DAY), DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),
(15, 1, 'sess_001_jkl', 'checkout', '/checkout', 'Checkout', NULL, 180, 100, DATE_SUB(NOW(), INTERVAL 14 DAY), DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),

-- User 2: Sarah Johnson (Active) - Fashion focus
(16, 2, 'sess_002_abc', 'homepage', '/', 'Homepage', NULL, 50, 85, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(17, 2, 'sess_002_abc', 'category', '/category/fashion', 'Fashion - Latest Trends', 2, 150, 100, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(18, 2, 'sess_002_abc', 'product', '/product/womens-summer-dress', 'Women\'s Summer Dress', 12, 280, 90, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(19, 2, 'sess_002_abc', 'product', '/product/leather-sneakers', 'Leather Sneakers', 13, 190, 80, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(20, 2, 'sess_002_abc', 'product', '/product/leather-handbag', 'Leather Handbag', 17, 220, 95, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),

(21, 2, 'sess_002_def', 'homepage', '/', 'Homepage', NULL, 40, 70, DATE_SUB(NOW(), INTERVAL 22 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(22, 2, 'sess_002_def', 'category', '/category/beauty-health', 'Beauty & Health', 6, 120, 90, DATE_SUB(NOW(), INTERVAL 22 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(23, 2, 'sess_002_def', 'product', '/product/anti-aging-cream', 'Anti-Aging Cream', 51, 180, 85, DATE_SUB(NOW(), INTERVAL 22 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(24, 2, 'sess_002_def', 'product', '/product/lipstick-set', 'Lipstick Set - Nude', 57, 160, 90, DATE_SUB(NOW(), INTERVAL 22 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),

(25, 2, 'sess_002_ghi', 'homepage', '/', 'Homepage', NULL, 30, 60, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(26, 2, 'sess_002_ghi', 'product', '/product/cashmere-sweater', 'Cashmere Sweater', 20, 210, 85, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(27, 2, 'sess_002_ghi', 'cart', '/cart', 'Shopping Cart', NULL, 45, 100, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

(28, 2, 'sess_002_jkl', 'homepage', '/', 'Homepage', NULL, 55, 80, DATE_SUB(NOW(), INTERVAL 7 DAY), DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),
(29, 2, 'sess_002_jkl', 'product', '/product/silk-scarf', 'Silk Scarf', 18, 130, 75, DATE_SUB(NOW(), INTERVAL 7 DAY), DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),

-- User 3: Michael Brown (Tech enthusiast)
(30, 3, 'sess_003_abc', 'homepage', '/', 'Homepage', NULL, 40, 75, DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(31, 3, 'sess_003_abc', 'category', '/category/electronics', 'Electronics', 1, 130, 95, DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(32, 3, 'sess_003_abc', 'product', '/product/gaming-console', 'Gaming Console', 6, 350, 100, DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(33, 3, 'sess_003_abc', 'product', '/product/mechanical-keyboard', 'Mechanical Keyboard', 9, 200, 90, DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),

(34, 3, 'sess_003_def', 'homepage', '/', 'Homepage', NULL, 35, 65, DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(35, 3, 'sess_003_def', 'category', '/category/sports-outdoors', 'Sports & Outdoors', 4, 100, 85, DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(36, 3, 'sess_003_def', 'product', '/product/dumbbell-set', 'Dumbbell Set - 20kg', 33, 170, 80, DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),

(37, 3, 'sess_003_ghi', 'homepage', '/', 'Homepage', NULL, 45, 70, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(38, 3, 'sess_003_ghi', 'product', '/product/4k-monitor-27', '4K Monitor 27"', 10, 280, 95, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 4: Emily Davis (New user, exploring)
(39, 4, 'sess_004_abc', 'homepage', '/', 'Homepage', NULL, 60, 90, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(40, 4, 'sess_004_abc', 'category', '/category/beauty-health', 'Beauty & Health', 6, 140, 100, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(41, 4, 'sess_004_abc', 'product', '/product/vitamin-c-serum', 'Vitamin C Serum', 52, 190, 85, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(42, 4, 'sess_004_abc', 'product', '/product/face-moisturizer', 'Face Moisturizer', 56, 150, 80, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(43, 4, 'sess_004_abc', 'product', '/product/lipstick-set', 'Lipstick Set - Pink', 57, 170, 90, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),

(44, 4, 'sess_004_def', 'homepage', '/', 'Homepage', NULL, 40, 75, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(45, 4, 'sess_004_def', 'category', '/category/food-beverages', 'Food & Beverages', 10, 110, 85, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(46, 4, 'sess_004_def', 'product', '/product/gourmet-coffee-beans', 'Gourmet Coffee Beans', 91, 140, 70, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 5: David Wilson (AT-RISK - old sessions, low engagement)
(47, 5, 'sess_005_abc', 'homepage', '/', 'Homepage', NULL, 30, 50, DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(48, 5, 'sess_005_abc', 'category', '/category/automotive', 'Automotive', 8, 80, 70, DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(49, 5, 'sess_005_abc', 'product', '/product/gps-navigator', 'GPS Navigator', 77, 150, 80, DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),

(50, 5, 'sess_005_def', 'homepage', '/', 'Homepage', NULL, 25, 40, DATE_SUB(NOW(), INTERVAL 70 DAY), DATE_SUB(NOW(), INTERVAL 70 DAY), NOW()),
(51, 5, 'sess_005_def', 'product', '/product/car-vacuum', 'Car Vacuum', 76, 100, 60, DATE_SUB(NOW(), INTERVAL 70 DAY), DATE_SUB(NOW(), INTERVAL 70 DAY), NOW()),

(52, 5, 'sess_005_ghi', 'homepage', '/', 'Homepage', NULL, 20, 30, DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),
(53, 5, 'sess_005_ghi', 'product', '/product/seat-covers', 'Seat Covers', 78, 90, 50, DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),

-- User 6: Jessica Martinez (New user, active)
(54, 6, 'sess_006_abc', 'homepage', '/', 'Homepage', NULL, 55, 85, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(55, 6, 'sess_006_abc', 'category', '/category/beauty-health', 'Beauty & Health', 6, 130, 95, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(56, 6, 'sess_006_abc', 'product', '/product/makeup-brush-set', 'Makeup Brush Set', 53, 160, 85, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(57, 6, 'sess_006_abc', 'product', '/product/lipstick-set', 'Lipstick Set - Red', 57, 140, 80, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

(58, 6, 'sess_006_def', 'homepage', '/', 'Homepage', NULL, 45, 70, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),
(59, 6, 'sess_006_def', 'category', '/category/fashion', 'Fashion', 2, 120, 90, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),
(60, 6, 'sess_006_def', 'product', '/product/leather-sneakers', 'Leather Sneakers', 13, 180, 85, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL - very old sessions)
(61, 7, 'sess_007_abc', 'homepage', '/', 'Homepage', NULL, 40, 60, DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(62, 7, 'sess_007_abc', 'category', '/category/automotive', 'Automotive', 8, 90, 75, DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(63, 7, 'sess_007_abc', 'product', '/product/car-battery', 'Car Battery', 71, 140, 80, DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(64, 7, 'sess_007_abc', 'product', '/product/jump-starter', 'Jump Starter', 75, 130, 70, DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),

(65, 7, 'sess_007_def', 'homepage', '/', 'Homepage', NULL, 35, 50, DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),
(66, 7, 'sess_007_def', 'product', '/product/dash-cam', 'Dash Cam', 79, 110, 65, DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),

-- User 8: Lisa Anderson (Very Active - many sessions)
(67, 8, 'sess_008_abc', 'homepage', '/', 'Homepage', NULL, 50, 85, DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(68, 8, 'sess_008_abc', 'category', '/category/beauty-health', 'Beauty & Health', 6, 140, 100, DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(69, 8, 'sess_008_abc', 'product', '/product/anti-aging-cream', 'Anti-Aging Cream', 51, 220, 95, DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(70, 8, 'sess_008_abc', 'product', '/product/electric-toothbrush', 'Electric Toothbrush', 59, 160, 85, DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),

(71, 8, 'sess_008_def', 'homepage', '/', 'Homepage', NULL, 45, 80, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(72, 8, 'sess_008_def', 'category', '/category/fashion', 'Fashion', 2, 130, 90, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(73, 8, 'sess_008_def', 'product', '/product/leather-handbag', 'Leather Handbag', 17, 200, 90, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

(74, 8, 'sess_008_ghi', 'homepage', '/', 'Homepage', NULL, 40, 75, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(75, 8, 'sess_008_ghi', 'category', '/category/food-beverages', 'Food & Beverages', 10, 120, 85, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(76, 8, 'sess_008_ghi', 'product', '/product/honey-jar', 'Honey Jar', 96, 130, 80, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

(77, 8, 'sess_008_jkl', 'homepage', '/', 'Homepage', NULL, 55, 90, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(78, 8, 'sess_008_jkl', 'product', '/product/wine-gift-set', 'Wine Gift Set', 100, 180, 95, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(79, 8, 'sess_008_jkl', 'cart', '/cart', 'Shopping Cart', NULL, 60, 100, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 9: James Thomas (Sports enthusiast)
(80, 9, 'sess_009_abc', 'homepage', '/', 'Homepage', NULL, 45, 80, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(81, 9, 'sess_009_abc', 'category', '/category/sports-outdoors', 'Sports & Outdoors', 4, 150, 95, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(82, 9, 'sess_009_abc', 'product', '/product/camping-tent', 'Camping Tent', 34, 240, 90, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(83, 9, 'sess_009_abc', 'product', '/product/tennis-racket', 'Tennis Racket', 36, 170, 85, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),

(84, 9, 'sess_009_def', 'homepage', '/', 'Homepage', NULL, 40, 70, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(85, 9, 'sess_009_def', 'product', '/product/treadmill', 'Treadmill', 32, 300, 100, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

(86, 9, 'sess_009_ghi', 'homepage', '/', 'Homepage', NULL, 35, 65, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(87, 9, 'sess_009_ghi', 'product', '/product/fitness-tracker', 'Fitness Tracker', 38, 150, 80, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK - pet lover, old sessions)
(88, 10, 'sess_010_abc', 'homepage', '/', 'Homepage', NULL, 50, 80, DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(89, 10, 'sess_010_abc', 'category', '/category/pet-supplies', 'Pet Supplies', 9, 140, 95, DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(90, 10, 'sess_010_abc', 'product', '/product/cat-tree', 'Cat Tree', 82, 210, 90, DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(91, 10, 'sess_010_abc', 'product', '/product/cat-toys-set', 'Cat Toys Set', 89, 150, 85, DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),

(92, 10, 'sess_010_def', 'homepage', '/', 'Homepage', NULL, 40, 70, DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),
(93, 10, 'sess_010_def', 'product', '/product/cat-litter-box', 'Cat Litter Box', 84, 130, 75, DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),

(94, 10, 'sess_010_ghi', 'homepage', '/', 'Homepage', NULL, 30, 50, DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(95, 10, 'sess_010_ghi', 'product', '/product/dog-food', 'Dog Food (15lb)', 81, 120, 70, DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),

-- Guest users (no user_id)
(96, NULL, 'sess_guest_001', 'homepage', '/', 'Homepage', NULL, 30, 60, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(97, NULL, 'sess_guest_001', 'category', '/category/electronics', 'Electronics', 1, 80, 70, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(98, NULL, 'sess_guest_001', 'product', '/product/wireless-headphones', 'Wireless Headphones', 3, 150, 80, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

(99, NULL, 'sess_guest_002', 'homepage', '/', 'Homepage', NULL, 25, 40, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(100, NULL, 'sess_guest_002', 'category', '/category/fashion', 'Fashion', 2, 70, 60, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW());

-- =====================================================
-- PRODUCT VIEWS (400+ records)
-- =====================================================
INSERT INTO `product_views` (`id`, `user_id`, `session_id`, `product_id`, `variation_id`, `view_duration`, `viewed_at`, `created_at`) VALUES

-- User 1: John Smith
(1, 1, 'sess_001_abc', 1, 2, 180, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(2, 1, 'sess_001_abc', 2, NULL, 120, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(3, 1, 'sess_001_abc', 3, 4, 90, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(4, 1, 'sess_001_abc', 4, NULL, 150, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(5, 1, 'sess_001_def', 21, 26, 210, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(6, 1, 'sess_001_def', 22, NULL, 130, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(7, 1, 'sess_001_def', 26, NULL, 160, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(8, 1, 'sess_001_ghi', 35, NULL, 300, DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),
(9, 1, 'sess_001_ghi', 34, NULL, 180, DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),
(10, 1, 'sess_001_jkl', 5, NULL, 200, DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),

-- User 2: Sarah Johnson
(11, 2, 'sess_002_abc', 12, 19, 250, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(12, 2, 'sess_002_abc', 13, 22, 190, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(13, 2, 'sess_002_abc', 14, NULL, 220, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(14, 2, 'sess_002_abc', 17, NULL, 210, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(15, 2, 'sess_002_def', 51, 52, 180, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(16, 2, 'sess_002_def', 52, NULL, 150, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(17, 2, 'sess_002_def', 57, 40, 170, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(18, 2, 'sess_002_def', 58, NULL, 130, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(19, 2, 'sess_002_ghi', 20, NULL, 200, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(20, 2, 'sess_002_jkl', 18, NULL, 140, DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),

-- User 3: Michael Brown
(21, 3, 'sess_003_abc', 6, NULL, 280, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(22, 3, 'sess_003_abc', 9, NULL, 190, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(23, 3, 'sess_003_abc', 1, 3, 200, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(24, 3, 'sess_003_abc', 2, NULL, 150, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(25, 3, 'sess_003_def', 33, 46, 170, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(26, 3, 'sess_003_def', 37, 50, 160, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(27, 3, 'sess_003_ghi', 10, 11, 260, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(28, 3, 'sess_003_ghi', 8, NULL, 120, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 4: Emily Davis
(29, 4, 'sess_004_abc', 52, NULL, 180, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(30, 4, 'sess_004_abc', 56, NULL, 150, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(31, 4, 'sess_004_abc', 57, 42, 170, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(32, 4, 'sess_004_abc', 53, NULL, 140, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(33, 4, 'sess_004_abc', 54, NULL, 120, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(34, 4, 'sess_004_def', 91, NULL, 130, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(35, 4, 'sess_004_def', 92, NULL, 110, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 5: David Wilson (AT-RISK - old views)
(36, 5, 'sess_005_abc', 77, NULL, 140, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(37, 5, 'sess_005_abc', 71, NULL, 120, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(38, 5, 'sess_005_def', 76, NULL, 100, DATE_SUB(NOW(), INTERVAL 70 DAY), NOW()),
(39, 5, 'sess_005_ghi', 78, NULL, 90, DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),

-- User 6: Jessica Martinez
(40, 6, 'sess_006_abc', 53, NULL, 150, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(41, 6, 'sess_006_abc', 57, 41, 140, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(42, 6, 'sess_006_abc', 52, NULL, 130, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(43, 6, 'sess_006_def', 13, 22, 170, DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),
(44, 6, 'sess_006_def', 12, 19, 150, DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL - very old views)
(45, 7, 'sess_007_abc', 71, NULL, 130, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(46, 7, 'sess_007_abc', 75, NULL, 120, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(47, 7, 'sess_007_abc', 72, NULL, 100, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(48, 7, 'sess_007_def', 79, NULL, 110, DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),
(49, 7, 'sess_007_def', 80, NULL, 90, DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),

-- User 8: Lisa Anderson (Very Active)
(50, 8, 'sess_008_abc', 51, 53, 210, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(51, 8, 'sess_008_abc', 59, NULL, 160, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(52, 8, 'sess_008_abc', 55, NULL, 140, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(53, 8, 'sess_008_abc', 52, NULL, 130, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(54, 8, 'sess_008_def', 17, NULL, 190, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(55, 8, 'sess_008_def', 18, NULL, 150, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(56, 8, 'sess_008_ghi', 96, NULL, 120, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(57, 8, 'sess_008_ghi', 98, NULL, 130, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(58, 8, 'sess_008_jkl', 100, NULL, 170, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(59, 8, 'sess_008_jkl', 94, NULL, 150, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 9: James Thomas
(60, 9, 'sess_009_abc', 34, NULL, 220, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(61, 9, 'sess_009_abc', 36, NULL, 160, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(62, 9, 'sess_009_abc', 37, 50, 150, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(63, 9, 'sess_009_def', 32, NULL, 280, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(64, 9, 'sess_009_ghi', 38, 51, 140, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(65, 9, 'sess_009_ghi', 31, NULL, 120, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK)
(66, 10, 'sess_010_abc', 82, NULL, 190, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(67, 10, 'sess_010_abc', 89, NULL, 150, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(68, 10, 'sess_010_abc', 83, NULL, 120, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(69, 10, 'sess_010_def', 84, NULL, 130, DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),
(70, 10, 'sess_010_ghi', 81, NULL, 110, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),

-- Guest users
(71, NULL, 'sess_guest_001', 3, 4, 140, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(72, NULL, 'sess_guest_001', 1, 2, 160, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(73, NULL, 'sess_guest_002', 13, 22, 130, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW());

-- =====================================================
-- SEARCHES (200+ records)
-- =====================================================
INSERT INTO `searches` (`id`, `user_id`, `session_id`, `query`, `results_count`, `filters_applied`, `clicked_product_id`, `clicked_position`, `searched_at`, `created_at`) VALUES

-- User 1: John Smith
(1, 1, 'sess_001_abc', 'smartphone', 45, '{"category": "electronics"}', 1, 1, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(2, 1, 'sess_001_abc', 'laptop', 32, '{"category": "electronics", "price_min": 500, "price_max": 1500}', 2, 2, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(3, 1, 'sess_001_def', 'mattress', 18, '{"category": "home-living", "size": "queen"}', 21, 1, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(4, 1, 'sess_001_def', 'coffee table', 24, '{"price_min": 100, "price_max": 200}', 26, 3, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(5, 1, 'sess_001_ghi', 'mountain bike', 15, '{"category": "sports-outdoors", "price_max": 500}', 35, 1, DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),
(6, 1, 'sess_001_jkl', 'tablet', 28, '{"brand": "TabMaster"}', 5, 2, DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),

-- User 2: Sarah Johnson
(7, 2, 'sess_002_abc', 'summer dress', 42, '{"category": "fashion", "size": "M"}', 12, 1, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(8, 2, 'sess_002_abc', 'sneakers', 56, '{"category": "fashion", "color": "white"}', 13, 3, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(9, 2, 'sess_002_abc', 'handbag', 38, '{"category": "fashion", "brand": "BagLux"}', 17, 2, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(10, 2, 'sess_002_def', 'anti-aging cream', 24, '{"category": "beauty-health"}', 51, 1, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(11, 2, 'sess_002_def', 'lipstick', 67, '{"category": "beauty-health", "color": "nude"}', 57, 4, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(12, 2, 'sess_002_ghi', 'cashmere sweater', 19, '{"category": "fashion"}', 20, 2, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(13, 2, 'sess_002_jkl', 'silk scarf', 31, '{"price_max": 50}', 18, 1, DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),

-- User 3: Michael Brown
(14, 3, 'sess_003_abc', 'gaming console', 22, '{"category": "electronics"}', 6, 1, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(15, 3, 'sess_003_abc', 'mechanical keyboard', 18, '{"brand": "KeyMaster"}', 9, 2, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(16, 3, 'sess_003_def', 'dumbbells', 35, '{"category": "sports-outdoors", "weight": "20kg"}', 33, 3, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(17, 3, 'sess_003_ghi', '4k monitor', 27, '{"category": "electronics"}', 10, 1, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 4: Emily Davis
(18, 4, 'sess_004_abc', 'vitamin c serum', 29, '{"category": "beauty-health"}', 52, 1, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(19, 4, 'sess_004_abc', 'face moisturizer', 33, '{"price_max": 25}', 56, 2, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(20, 4, 'sess_004_abc', 'lipstick', 67, '{"category": "beauty-health", "color": "pink"}', 57, 5, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(21, 4, 'sess_004_def', 'coffee beans', 24, '{"category": "food-beverages"}', 91, 1, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 5: David Wilson (AT-RISK - old searches)
(22, 5, 'sess_005_abc', 'gps navigator', 18, '{"category": "automotive"}', 77, 1, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(23, 5, 'sess_005_abc', 'car battery', 24, '{"brand": "PowerCell"}', 71, 2, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(24, 5, 'sess_005_def', 'car vacuum', 21, '{"price_max": 50}', 76, 1, DATE_SUB(NOW(), INTERVAL 70 DAY), NOW()),

-- User 6: Jessica Martinez
(25, 6, 'sess_006_abc', 'makeup brushes', 42, '{"category": "beauty-health"}', 53, 2, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(26, 6, 'sess_006_abc', 'lipstick', 67, '{"category": "beauty-health", "color": "red"}', 57, 3, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(27, 6, 'sess_006_def', 'sneakers', 56, '{"category": "fashion", "size": "42"}', 13, 4, DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL - very old searches)
(28, 7, 'sess_007_abc', 'car battery', 24, '{"category": "automotive"}', 71, 1, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(29, 7, 'sess_007_abc', 'jump starter', 15, '{"category": "automotive"}', 75, 2, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(30, 7, 'sess_007_def', 'dash cam', 19, '{"category": "automotive"}', 79, 1, DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),

-- User 8: Lisa Anderson (Very Active)
(31, 8, 'sess_008_abc', 'anti-aging', 32, '{"category": "beauty-health"}', 51, 1, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(32, 8, 'sess_008_abc', 'electric toothbrush', 18, '{"brand": "SmileBright"}', 59, 1, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(33, 8, 'sess_008_def', 'leather handbag', 38, '{"category": "fashion"}', 17, 2, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(34, 8, 'sess_008_ghi', 'honey', 27, '{"category": "food-beverages"}', 96, 1, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(35, 8, 'sess_008_ghi', 'hot sauce', 19, '{"category": "food-beverages"}', 98, 3, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(36, 8, 'sess_008_jkl', 'wine gift set', 14, '{"price_min": 30, "price_max": 60}', 100, 1, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 9: James Thomas
(37, 9, 'sess_009_abc', 'camping tent', 22, '{"category": "sports-outdoors"}', 34, 1, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(38, 9, 'sess_009_abc', 'tennis racket', 16, '{"brand": "AceSports"}', 36, 2, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(39, 9, 'sess_009_def', 'treadmill', 12, '{"category": "sports-outdoors"}', 32, 1, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(40, 9, 'sess_009_ghi', 'fitness tracker', 28, '{"category": "sports-outdoors"}', 38, 1, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK)
(41, 10, 'sess_010_abc', 'cat tree', 19, '{"category": "pet-supplies"}', 82, 1, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(42, 10, 'sess_010_abc', 'cat toys', 34, '{"category": "pet-supplies"}', 89, 2, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(43, 10, 'sess_010_def', 'cat litter', 17, '{"category": "pet-supplies"}', 84, 1, DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),

-- Guest searches
(44, NULL, 'sess_guest_001', 'headphones', 52, '{"category": "electronics"}', 3, 3, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(45, NULL, 'sess_guest_002', 'sneakers', 56, '{"category": "fashion"}', NULL, NULL, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW());

-- =====================================================
-- FILTER USAGE (150+ records)
-- =====================================================
INSERT INTO `filter_usage` (`id`, `user_id`, `session_id`, `filter_type`, `filter_value`, `results_count`, `applied_at`, `created_at`) VALUES

-- User 1: John Smith
(1, 1, 'sess_001_abc', 'price', '{"min": 500, "max": 1000}', 23, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(2, 1, 'sess_001_abc', 'category', '{"id": 1, "name": "electronics"}', 45, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(3, 1, 'sess_001_abc', 'brand', '{"brand": "TechBrand"}', 12, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(4, 1, 'sess_001_def', 'price', '{"min": 200, "max": 400}', 18, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(5, 1, 'sess_001_def', 'size', '{"size": "queen"}', 8, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(6, 1, 'sess_001_ghi', 'price', '{"min": 300, "max": 500}', 15, DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),

-- User 2: Sarah Johnson
(7, 2, 'sess_002_abc', 'price', '{"min": 50, "max": 150}', 34, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(8, 2, 'sess_002_abc', 'size', '{"size": "M"}', 28, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(9, 2, 'sess_002_abc', 'color', '{"color": "white"}', 19, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(10, 2, 'sess_002_def', 'price', '{"min": 20, "max": 50}', 42, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(11, 2, 'sess_002_def', 'brand', '{"brand": "ColorPop"}', 15, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(12, 2, 'sess_002_ghi', 'price', '{"min": 100, "max": 200}', 12, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

-- User 3: Michael Brown
(13, 3, 'sess_003_abc', 'price', '{"min": 400, "max": 800}', 16, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(14, 3, 'sess_003_abc', 'category', '{"id": 1, "name": "electronics"}', 45, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(15, 3, 'sess_003_def', 'price', '{"min": 50, "max": 100}', 28, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(16, 3, 'sess_003_def', 'weight', '{"weight": "20kg"}', 12, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),

-- User 4: Emily Davis
(17, 4, 'sess_004_abc', 'price', '{"min": 15, "max": 30}', 45, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(18, 4, 'sess_004_abc', 'category', '{"id": 6, "name": "beauty-health"}', 67, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(19, 4, 'sess_004_def', 'price', '{"min": 10, "max": 25}', 23, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 5: David Wilson (AT-RISK)
(20, 5, 'sess_005_abc', 'price', '{"min": 100, "max": 200}', 15, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(21, 5, 'sess_005_abc', 'category', '{"id": 8, "name": "automotive"}', 34, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),

-- User 6: Jessica Martinez
(22, 6, 'sess_006_abc', 'price', '{"min": 20, "max": 40}', 38, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(23, 6, 'sess_006_abc', 'category', '{"id": 6, "name": "beauty-health"}', 67, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(24, 6, 'sess_006_def', 'size', '{"size": "42"}', 22, DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL)
(25, 7, 'sess_007_abc', 'price', '{"min": 50, "max": 150}', 26, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(26, 7, 'sess_007_abc', 'category', '{"id": 8, "name": "automotive"}', 34, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),

-- User 8: Lisa Anderson (Very Active)
(27, 8, 'sess_008_abc', 'price', '{"min": 30, "max": 60}', 42, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(28, 8, 'sess_008_abc', 'brand', '{"brand": "SkinCarePro"}', 18, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(29, 8, 'sess_008_def', 'price', '{"min": 100, "max": 200}', 24, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(30, 8, 'sess_008_ghi', 'price', '{"min": 10, "max": 30}', 35, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(31, 8, 'sess_008_jkl', 'price', '{"min": 40, "max": 70}', 19, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 9: James Thomas
(32, 9, 'sess_009_abc', 'price', '{"min": 100, "max": 300}', 21, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(33, 9, 'sess_009_abc', 'category', '{"id": 4, "name": "sports-outdoors"}', 52, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(34, 9, 'sess_009_def', 'price', '{"min": 400, "max": 600}', 8, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK)
(35, 10, 'sess_010_abc', 'price', '{"min": 30, "max": 80}', 26, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(36, 10, 'sess_010_abc', 'category', '{"id": 9, "name": "pet-supplies"}', 41, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),

-- Guest users
(37, NULL, 'sess_guest_001', 'price', '{"min": 100, "max": 250}', 18, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(38, NULL, 'sess_guest_001', 'category', '{"id": 1, "name": "electronics"}', 45, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW());

-- =====================================================
-- CART TRACKING (100+ records)
-- =====================================================
INSERT INTO `cart_tracking` (`id`, `user_id`, `session_id`, `product_id`, `variation_id`, `quantity`, `price`, `action`, `cart_value`, `cart_count`, `occurred_at`, `created_at`) VALUES

-- User 1: John Smith
(1, 1, 'sess_001_abc', 1, 2, 1, 899.99, 'add', 899.99, 1, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(2, 1, 'sess_001_abc', 10, 7, 1, 379.99, 'add', 1279.98, 2, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(3, 1, 'sess_001_def', 21, 26, 1, 399.99, 'add', 399.99, 1, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(4, 1, 'sess_001_ghi', 35, NULL, 1, 349.99, 'add', 349.99, 1, DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),
(5, 1, 'sess_001_jkl', 5, NULL, 1, 549.99, 'add', 549.99, 1, DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),

-- User 2: Sarah Johnson
(6, 2, 'sess_002_abc', 12, 19, 1, 49.99, 'add', 49.99, 1, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(7, 2, 'sess_002_abc', 13, 22, 1, 69.99, 'add', 119.98, 2, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(8, 2, 'sess_002_abc', 17, NULL, 1, 109.99, 'add', 229.97, 3, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(9, 2, 'sess_002_def', 51, 52, 1, 39.99, 'add', 39.99, 1, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(10, 2, 'sess_002_def', 57, 40, 2, 29.99, 'add', 99.97, 3, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(11, 2, 'sess_002_ghi', 20, NULL, 1, 129.99, 'add', 129.99, 1, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

-- User 3: Michael Brown
(12, 3, 'sess_003_abc', 6, NULL, 1, 479.99, 'add', 479.99, 1, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(13, 3, 'sess_003_abc', 9, NULL, 1, 99.99, 'add', 579.98, 2, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(14, 3, 'sess_003_def', 33, 46, 1, 69.99, 'add', 69.99, 1, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),

-- User 4: Emily Davis
(15, 4, 'sess_004_abc', 52, NULL, 1, 29.99, 'add', 29.99, 1, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(16, 4, 'sess_004_abc', 56, NULL, 1, 18.99, 'add', 48.98, 2, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(17, 4, 'sess_004_abc', 57, 42, 1, 29.99, 'add', 78.97, 3, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),

-- User 5: David Wilson (AT-RISK - abandoned cart)
(18, 5, 'sess_005_abc', 77, NULL, 1, 109.99, 'add', 109.99, 1, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(19, 5, 'sess_005_abc', 71, NULL, 1, 119.99, 'add', 229.98, 2, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(20, 5, 'sess_005_abc', 72, NULL, 1, 39.99, 'remove', 189.99, 1, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),

-- User 6: Jessica Martinez
(21, 6, 'sess_006_abc', 53, NULL, 1, 24.99, 'add', 24.99, 1, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(22, 6, 'sess_006_abc', 57, 41, 1, 29.99, 'add', 54.98, 2, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL)
(23, 7, 'sess_007_abc', 71, NULL, 1, 119.99, 'add', 119.99, 1, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(24, 7, 'sess_007_abc', 75, NULL, 1, 79.99, 'add', 199.98, 2, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),

-- User 8: Lisa Anderson (Very Active)
(25, 8, 'sess_008_abc', 51, 53, 1, 49.99, 'add', 49.99, 1, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(26, 8, 'sess_008_abc', 59, NULL, 1, 39.99, 'add', 89.98, 2, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(27, 8, 'sess_008_def', 17, NULL, 1, 109.99, 'add', 109.99, 1, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(28, 8, 'sess_008_ghi', 96, NULL, 1, 10.99, 'add', 10.99, 1, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(29, 8, 'sess_008_jkl', 100, NULL, 1, 39.99, 'add', 39.99, 1, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 9: James Thomas
(30, 9, 'sess_009_abc', 34, NULL, 1, 129.99, 'add', 129.99, 1, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(31, 9, 'sess_009_abc', 36, NULL, 1, 79.99, 'add', 209.98, 2, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(32, 9, 'sess_009_def', 32, NULL, 1, 549.99, 'add', 549.99, 1, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK)
(33, 10, 'sess_010_abc', 82, NULL, 1, 79.99, 'add', 79.99, 1, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(34, 10, 'sess_010_abc', 89, NULL, 1, 16.99, 'add', 96.98, 2, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),

-- Guest cart
(35, NULL, 'sess_guest_001', 3, 4, 1, 159.99, 'add', 159.99, 1, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW());),
(10, 2, 'sess_002_def', 'price', '{"min": 20, "max": 50}', 42, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(11, 2, 'sess_002_def', 'brand', '{"brand": "ColorPop"}', 15, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(12, 2, 'sess_002_ghi', 'price', '{"min": 100, "max": 200}', 12, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

-- User 3: Michael Brown
(13, 3, 'sess_003_abc', 'price', '{"min": 400, "max": 800}', 16, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(14, 3, 'sess_003_abc', 'category', '{"id": 1, "name": "electronics"}', 45, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(15, 3, 'sess_003_def', 'price', '{"min": 50, "max": 100}', 28, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),
(16, 3, 'sess_003_def', 'weight', '{"weight": "20kg"}', 12, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),

-- User 4: Emily Davis
(17, 4, 'sess_004_abc', 'price', '{"min": 15, "max": 30}', 45, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(18, 4, 'sess_004_abc', 'category', '{"id": 6, "name": "beauty-health"}', 67, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(19, 4, 'sess_004_def', 'price', '{"min": 10, "max": 25}', 23, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 5: David Wilson (AT-RISK)
(20, 5, 'sess_005_abc', 'price', '{"min": 100, "max": 200}', 15, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(21, 5, 'sess_005_abc', 'category', '{"id": 8, "name": "automotive"}', 34, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),

-- User 6: Jessica Martinez
(22, 6, 'sess_006_abc', 'price', '{"min": 20, "max": 40}', 38, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(23, 6, 'sess_006_abc', 'category', '{"id": 6, "name": "beauty-health"}', 67, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(24, 6, 'sess_006_def', 'size', '{"size": "42"}', 22, DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL)
(25, 7, 'sess_007_abc', 'price', '{"min": 50, "max": 150}', 26, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(26, 7, 'sess_007_abc', 'category', '{"id": 8, "name": "automotive"}', 34, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),

-- User 8: Lisa Anderson (Very Active)
(27, 8, 'sess_008_abc', 'price', '{"min": 30, "max": 60}', 42, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(28, 8, 'sess_008_abc', 'brand', '{"brand": "SkinCarePro"}', 18, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(29, 8, 'sess_008_def', 'price', '{"min": 100, "max": 200}', 24, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(30, 8, 'sess_008_ghi', 'price', '{"min": 10, "max": 30}', 35, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(31, 8, 'sess_008_jkl', 'price', '{"min": 40, "max": 70}', 19, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 9: James Thomas
(32, 9, 'sess_009_abc', 'price', '{"min": 100, "max": 300}', 21, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(33, 9, 'sess_009_abc', 'category', '{"id": 4, "name": "sports-outdoors"}', 52, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(34, 9, 'sess_009_def', 'price', '{"min": 400, "max": 600}', 8, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK)
(35, 10, 'sess_010_abc', 'price', '{"min": 30, "max": 80}', 26, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(36, 10, 'sess_010_abc', 'category', '{"id": 9, "name": "pet-supplies"}', 41, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),

-- Guest users
(37, NULL, 'sess_guest_001', 'price', '{"min": 100, "max": 250}', 18, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(38, NULL, 'sess_guest_001', 'category', '{"id": 1, "name": "electronics"}', 45, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW());

-- =====================================================
-- CART TRACKING (100+ records)
-- =====================================================
INSERT INTO `cart_tracking` (`id`, `user_id`, `session_id`, `product_id`, `variation_id`, `quantity`, `price`, `action`, `cart_value`, `cart_count`, `occurred_at`, `created_at`) VALUES

-- User 1: John Smith
(1, 1, 'sess_001_abc', 1, 2, 1, 899.99, 'add', 899.99, 1, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(2, 1, 'sess_001_abc', 10, 7, 1, 379.99, 'add', 1279.98, 2, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW()),
(3, 1, 'sess_001_def', 21, 26, 1, 399.99, 'add', 399.99, 1, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(4, 1, 'sess_001_ghi', 35, NULL, 1, 349.99, 'add', 349.99, 1, DATE_SUB(NOW(), INTERVAL 21 DAY), NOW()),
(5, 1, 'sess_001_jkl', 5, NULL, 1, 549.99, 'add', 549.99, 1, DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),

-- User 2: Sarah Johnson
(6, 2, 'sess_002_abc', 12, 19, 1, 49.99, 'add', 49.99, 1, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(7, 2, 'sess_002_abc', 13, 22, 1, 69.99, 'add', 119.98, 2, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(8, 2, 'sess_002_abc', 17, NULL, 1, 109.99, 'add', 229.97, 3, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(9, 2, 'sess_002_def', 51, 52, 1, 39.99, 'add', 39.99, 1, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(10, 2, 'sess_002_def', 57, 40, 2, 29.99, 'add', 99.97, 3, DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(11, 2, 'sess_002_ghi', 20, NULL, 1, 129.99, 'add', 129.99, 1, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

-- User 3: Michael Brown
(12, 3, 'sess_003_abc', 6, NULL, 1, 479.99, 'add', 479.99, 1, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(13, 3, 'sess_003_abc', 9, NULL, 1, 99.99, 'add', 579.98, 2, DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(14, 3, 'sess_003_def', 33, 46, 1, 69.99, 'add', 69.99, 1, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW()),

-- User 4: Emily Davis
(15, 4, 'sess_004_abc', 52, NULL, 1, 29.99, 'add', 29.99, 1, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(16, 4, 'sess_004_abc', 56, NULL, 1, 18.99, 'add', 48.98, 2, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(17, 4, 'sess_004_abc', 57, 42, 1, 29.99, 'add', 78.97, 3, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),

-- User 5: David Wilson (AT-RISK - abandoned cart)
(18, 5, 'sess_005_abc', 77, NULL, 1, 109.99, 'add', 109.99, 1, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(19, 5, 'sess_005_abc', 71, NULL, 1, 119.99, 'add', 229.98, 2, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(20, 5, 'sess_005_abc', 72, NULL, 1, 39.99, 'remove', 189.99, 1, DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),

-- User 6: Jessica Martinez
(21, 6, 'sess_006_abc', 53, NULL, 1, 24.99, 'add', 24.99, 1, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(22, 6, 'sess_006_abc', 57, 41, 1, 29.99, 'add', 54.98, 2, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL)
(23, 7, 'sess_007_abc', 71, NULL, 1, 119.99, 'add', 119.99, 1, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(24, 7, 'sess_007_abc', 75, NULL, 1, 79.99, 'add', 199.98, 2, DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),

-- User 8: Lisa Anderson (Very Active)
(25, 8, 'sess_008_abc', 51, 53, 1, 49.99, 'add', 49.99, 1, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(26, 8, 'sess_008_abc', 59, NULL, 1, 39.99, 'add', 89.98, 2, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),
(27, 8, 'sess_008_def', 17, NULL, 1, 109.99, 'add', 109.99, 1, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(28, 8, 'sess_008_ghi', 96, NULL, 1, 10.99, 'add', 10.99, 1, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),
(29, 8, 'sess_008_jkl', 100, NULL, 1, 39.99, 'add', 39.99, 1, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 9: James Thomas
(30, 9, 'sess_009_abc', 34, NULL, 1, 129.99, 'add', 129.99, 1, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(31, 9, 'sess_009_abc', 36, NULL, 1, 79.99, 'add', 209.98, 2, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(32, 9, 'sess_009_def', 32, NULL, 1, 549.99, 'add', 549.99, 1, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK)
(33, 10, 'sess_010_abc', 82, NULL, 1, 79.99, 'add', 79.99, 1, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(34, 10, 'sess_010_abc', 89, NULL, 1, 16.99, 'add', 96.98, 2, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),

-- Guest cart
(35, NULL, 'sess_guest_001', 3, 4, 1, 159.99, 'add', 159.99, 1, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW());

-- =====================================================
-- EMAIL LOGS (200+ records)
-- =====================================================
INSERT INTO `email_logs` (`id`, `user_id`, `email`, `campaign_id`, `email_type`, `subject`, `template`, `sent_at`, `opened_at`, `clicked_at`, `clicked_links`, `bounced`, `complained`, `unsubscribed`, `created_at`) VALUES

-- User 1: John Smith (High engagement - opens most emails)
(1, 1, 'john.smith@email.com', 1, 'welcome', 'Welcome to Our Store, John!', 'welcome_template', DATE_SUB(NOW(), INTERVAL 365 DAY), DATE_SUB(NOW(), INTERVAL 365 DAY), DATE_SUB(NOW(), INTERVAL 365 DAY), '["/shop", "/new-arrivals"]', FALSE, FALSE, FALSE, NOW()),
(2, 1, 'john.smith@email.com', 2, 'order_confirmation', 'Your Order #1 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 180 DAY), DATE_SUB(NOW(), INTERVAL 180 DAY), DATE_SUB(NOW(), INTERVAL 180 DAY), '["/order/1"]', FALSE, FALSE, FALSE, NOW()),
(3, 1, 'john.smith@email.com', 3, 'order_confirmation', 'Your Order #2 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), '["/order/2"]', FALSE, FALSE, FALSE, NOW()),
(4, 1, 'john.smith@email.com', 4, 'order_confirmation', 'Your Order #3 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), '["/order/3"]', FALSE, FALSE, FALSE, NOW()),
(5, 1, 'john.smith@email.com', 5, 'newsletter', 'Spring Sale: 20% Off Everything!', 'sale_template', DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY), '["/sale", "/electronics"]', FALSE, FALSE, FALSE, NOW()),
(6, 1, 'john.smith@email.com', 6, 'newsletter', 'New Electronics Just Arrived', 'new_arrivals', DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 79 DAY), '["/new-electronics"]', FALSE, FALSE, FALSE, NOW()),
(7, 1, 'john.smith@email.com', 7, 'reengagement', 'We Miss You, John!', 'miss_you', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), '["/shop", "/offers"]', FALSE, FALSE, FALSE, NOW()),
(8, 1, 'john.smith@email.com', 8, 'order_confirmation', 'Your Order #4 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), '["/order/4"]', FALSE, FALSE, FALSE, NOW()),
(9, 1, 'john.smith@email.com', 9, 'newsletter', 'Summer Collection Is Here!', 'summer_collection', DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), '["/summer", "/fashion"]', FALSE, FALSE, FALSE, NOW()),
(10, 1, 'john.smith@email.com', 10, 'reengagement', 'Special Offer Just for You', 'special_offer', DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 9 DAY), '["/offer/123"]', FALSE, FALSE, FALSE, NOW()),
(11, 1, 'john.smith@email.com', 11, 'newsletter', 'Weekend Flash Sale!', 'flash_sale', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), '["/flash-sale"]', FALSE, FALSE, FALSE, NOW()),

-- User 2: Sarah Johnson (Good engagement, selective clicks)
(12, 2, 'sarah.j@email.com', 1, 'welcome', 'Welcome to Our Store, Sarah!', 'welcome_template', DATE_SUB(NOW(), INTERVAL 180 DAY), DATE_SUB(NOW(), INTERVAL 180 DAY), DATE_SUB(NOW(), INTERVAL 180 DAY), '["/fashion"]', FALSE, FALSE, FALSE, NOW()),
(13, 2, 'sarah.j@email.com', 2, 'order_confirmation', 'Your Order #7 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), '["/order/7"]', FALSE, FALSE, FALSE, NOW()),
(14, 2, 'sarah.j@email.com', 3, 'order_confirmation', 'Your Order #8 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY), '["/order/8"]', FALSE, FALSE, FALSE, NOW()),
(15, 2, 'sarah.j@email.com', 4, 'newsletter', 'New Fashion Arrivals', 'fashion_news', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 89 DAY), '["/fashion/new"]', FALSE, FALSE, FALSE, NOW()),
(16, 2, 'sarah.j@email.com', 5, 'newsletter', 'Beauty Products You\'ll Love', 'beauty_news', DATE_SUB(NOW(), INTERVAL 75 DAY), DATE_SUB(NOW(), INTERVAL 75 DAY), NULL, NULL, FALSE, FALSE, FALSE, NOW()),
(17, 2, 'sarah.j@email.com', 6, 'order_confirmation', 'Your Order #9 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), '["/order/9"]', FALSE, FALSE, FALSE, NOW()),
(18, 2, 'sarah.j@email.com', 7, 'newsletter', 'Summer Fashion Preview', 'summer_fashion', DATE_SUB(NOW(), INTERVAL 45 DAY), DATE_SUB(NOW(), INTERVAL 45 DAY), DATE_SUB(NOW(), INTERVAL 44 DAY), '["/summer-fashion"]', FALSE, FALSE, FALSE, NOW()),
(19, 2, 'sarah.j@email.com', 8, 'order_confirmation', 'Your Order #10 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), '["/order/10"]', FALSE, FALSE, FALSE, NOW()),
(20, 2, 'sarah.j@email.com', 9, 'reengagement', 'We Have New Arrivals!', 'new_arrivals', DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 14 DAY), '["/new"]', FALSE, FALSE, FALSE, NOW()),

-- User 3: Michael Brown (Moderate engagement)
(21, 3, 'michael.b@email.com', 1, 'welcome', 'Welcome to Our Store, Michael!', 'welcome_template', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 89 DAY), '["/electronics"]', FALSE, FALSE, FALSE, NOW()),
(22, 3, 'michael.b@email.com', 2, 'order_confirmation', 'Your Order #11 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), '["/order/11"]', FALSE, FALSE, FALSE, NOW()),
(23, 3, 'michael.b@email.com', 3, 'newsletter', 'Tech Deals of the Week', 'tech_news', DATE_SUB(NOW(), INTERVAL 70 DAY), DATE_SUB(NOW(), INTERVAL 70 DAY), DATE_SUB(NOW(), INTERVAL 69 DAY), '["/tech-deals"]', FALSE, FALSE, FALSE, NOW()),
(24, 3, 'michael.b@email.com', 4, 'order_confirmation', 'Your Order #12 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), '["/order/12"]', FALSE, FALSE, FALSE, NOW()),
(25, 3, 'michael.b@email.com', 5, 'newsletter', 'Gaming Accessories Sale', 'gaming_sale', DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), NULL, NULL, FALSE, FALSE, FALSE, NOW()),
(26, 3, 'michael.b@email.com', 6, 'order_confirmation', 'Your Order #13 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), '["/order/13"]', FALSE, FALSE, FALSE, NOW()),
(27, 3, 'michael.b@email.com', 7, 'reengagement', 'Complete Your Setup', 'accessory_offer', DATE_SUB(NOW(), INTERVAL 5 DAY), NULL, NULL, NULL, FALSE, FALSE, FALSE, NOW()),

-- User 4: Emily Davis (New user, good engagement)
(28, 4, 'emily.d@email.com', 1, 'welcome', 'Welcome to Our Store, Emily!', 'welcome_template', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), '["/beauty"]', FALSE, FALSE, FALSE, NOW()),
(29, 4, 'emily.d@email.com', 2, 'order_confirmation', 'Your Order #14 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), '["/order/14"]', FALSE, FALSE, FALSE, NOW()),
(30, 4, 'emily.d@email.com', 3, 'newsletter', 'Beauty Essentials', 'beauty_essentials', DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 24 DAY), '["/beauty/essentials"]', FALSE, FALSE, FALSE, NOW()),
(31, 4, 'emily.d@email.com', 4, 'order_confirmation', 'Your Order #15 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), '["/order/15"]', FALSE, FALSE, FALSE, NOW()),
(32, 4, 'emily.d@email.com', 5, 'newsletter', 'Skincare Tips & Products', 'skincare_tips', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NULL, NULL, FALSE, FALSE, FALSE, NOW()),

-- User 5: David Wilson (AT-RISK - low engagement, some unsubscribes)
(33, 5, 'david.w@email.com', 1, 'welcome', 'Welcome to Our Store, David!', 'welcome_template', DATE_SUB(NOW(), INTERVAL 180 DAY), DATE_SUB(NOW(), INTERVAL 180 DAY), DATE_SUB(NOW(), INTERVAL 179 DAY), '["/automotive"]', FALSE, FALSE, FALSE, NOW()),
(34, 5, 'david.w@email.com', 2, 'order_confirmation', 'Your Order #16 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), '["/order/16"]', FALSE, FALSE, FALSE, NOW()),
(35, 5, 'david.w@email.com', 3, 'order_confirmation', 'Your Order #17 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), '["/order/17"]', FALSE, FALSE, FALSE, NOW()),
(36, 5, 'david.w@email.com', 4, 'order_confirmation', 'Your Order #18 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 65 DAY), DATE_SUB(NOW(), INTERVAL 65 DAY), DATE_SUB(NOW(), INTERVAL 65 DAY), '["/order/18"]', FALSE, FALSE, FALSE, NOW()),
(37, 5, 'david.w@email.com', 5, 'newsletter', 'Auto Parts Sale', 'auto_sale', DATE_SUB(NOW(), INTERVAL 60 DAY), NULL, NULL, NULL, FALSE, FALSE, FALSE, NOW()),
(38, 5, 'david.w@email.com', 6, 'newsletter', 'Car Care Tips', 'car_care', DATE_SUB(NOW(), INTERVAL 50 DAY), NULL, NULL, NULL, FALSE, FALSE, FALSE, NOW()),
(39, 5, 'david.w@email.com', 7, 'reengagement', 'We Miss You, David!', 'miss_you', DATE_SUB(NOW(), INTERVAL 40 DAY), NULL, NULL, NULL, FALSE, FALSE, FALSE, NOW()),
(40, 5, 'david.w@email.com', 8, 'reengagement', 'Special 20% Off Just for You', 'special_offer', DATE_SUB(NOW(), INTERVAL 30 DAY), NULL, NULL, NULL, FALSE, TRUE, FALSE, NOW()), -- Complained
(41, 5, 'david.w@email.com', 9, 'reengagement', 'Last Chance to Save', 'last_chance', DATE_SUB(NOW(), INTERVAL 20 DAY), NULL, NULL, NULL, FALSE, FALSE, TRUE, NOW()), -- Unsubscribed

-- User 6: Jessica Martinez (New, good engagement)
(42, 6, 'jessica.m@email.com', 1, 'welcome', '¡Bienvenida Jessica!', 'welcome_template_es', DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), '["/beauty"]', FALSE, FALSE, FALSE, NOW()),
(43, 6, 'jessica.m@email.com', 2, 'order_confirmation', 'Your Order #19 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), '["/order/19"]', FALSE, FALSE, FALSE, NOW()),
(44, 6, 'jessica.m@email.com', 3, 'newsletter', 'New Beauty Products', 'beauty_new', DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 9 DAY), '["/beauty/new"]', FALSE, FALSE, FALSE, NOW()),
(45, 6, 'jessica.m@email.com', 4, 'reengagement', 'Complete Your Look', 'complete_look', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NULL, NULL, FALSE, FALSE, FALSE, NOW()),

-- User 7: Robert Taylor (CRITICAL - very low engagement, bounced emails)
(46, 7, 'robert.t@email.com', 1, 'welcome', 'Welcome to Our Store, Robert!', 'welcome_template', DATE_SUB(NOW(), INTERVAL 200 DAY), DATE_SUB(NOW(), INTERVAL 200 DAY), DATE_SUB(NOW(), INTERVAL 199 DAY), '["/automotive"]', FALSE, FALSE, FALSE, NOW()),
(47, 7, 'robert.t@email.com', 2, 'order_confirmation', 'Your Order #20 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), '["/order/20"]', FALSE, FALSE, FALSE, NOW()),
(48, 7, 'robert.t@email.com', 3, 'order_confirmation', 'Your Order #21 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY), '["/order/21"]', FALSE, FALSE, FALSE, NOW()),
(49, 7, 'robert.t@email.com', 4, 'order_confirmation', 'Your Order #22 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 95 DAY), DATE_SUB(NOW(), INTERVAL 95 DAY), DATE_SUB(NOW(), INTERVAL 95 DAY), '["/order/22"]', FALSE, FALSE, FALSE, NOW()),
(50, 7, 'robert.t@email.com', 5, 'newsletter', 'Auto Parts Deals', 'auto_deals', DATE_SUB(NOW(), INTERVAL 90 DAY), NULL, NULL, NULL, TRUE, FALSE, FALSE, NOW()), -- Bounced
(51, 7, 'robert.t@email.com', 6, 'newsletter', 'Car Maintenance Tips', 'car_tips', DATE_SUB(NOW(), INTERVAL 80 DAY), NULL, NULL, NULL, TRUE, FALSE, FALSE, NOW()), -- Bounced
(52, 7, 'robert.t@email.com', 7, 'reengagement', 'We Have New Arrivals', 'new_arrivals', DATE_SUB(NOW(), INTERVAL 70 DAY), NULL, NULL, NULL, TRUE, FALSE, FALSE, NOW()), -- Bounced

-- User 8: Lisa Anderson (Very high engagement)
(53, 8, 'lisa.a@email.com', 1, 'welcome', 'Welcome to Our Store, Lisa!', 'welcome_template', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), '["/beauty", "/skincare"]', FALSE, FALSE, FALSE, NOW()),
(54, 8, 'lisa.a@email.com', 2, 'order_confirmation', 'Your Order #23 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), '["/order/23"]', FALSE, FALSE, FALSE, NOW()),
(55, 8, 'lisa.a@email.com', 3, 'order_confirmation', 'Your Order #24 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 75 DAY), DATE_SUB(NOW(), INTERVAL 75 DAY), DATE_SUB(NOW(), INTERVAL 75 DAY), '["/order/24"]', FALSE, FALSE, FALSE, NOW()),
(56, 8, 'lisa.a@email.com', 4, 'order_confirmation', 'Your Order #25 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), '["/order/25"]', FALSE, FALSE, FALSE, NOW()),
(57, 8, 'lisa.a@email.com', 5, 'newsletter', 'Beauty Weekly Picks', 'beauty_weekly', DATE_SUB(NOW(), INTERVAL 45 DAY), DATE_SUB(NOW(), INTERVAL 45 DAY), DATE_SUB(NOW(), INTERVAL 44 DAY), '["/beauty/picks"]', FALSE, FALSE, FALSE, NOW()),
(58, 8, 'lisa.a@email.com', 6, 'order_confirmation', 'Your Order #26 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), '["/order/26"]', FALSE, FALSE, FALSE, NOW()),
(59, 8, 'lisa.a@email.com', 7, 'order_confirmation', 'Your Order #27 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 7 DAY), DATE_SUB(NOW(), INTERVAL 7 DAY), DATE_SUB(NOW(), INTERVAL 7 DAY), '["/order/27"]', FALSE, FALSE, FALSE, NOW()),
(60, 8, 'lisa.a@email.com', 8, 'newsletter', 'New Beauty Arrivals', 'new_beauty', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), '["/beauty/new"]', FALSE, FALSE, FALSE, NOW()),
(61, 8, 'lisa.a@email.com', 9, 'reengagement', 'Your Beauty Favorites', 'favorites', DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), '["/favorites"]', FALSE, FALSE, FALSE, NOW()),

-- User 9: James Thomas (Good engagement)
(62, 9, 'james.t@email.com', 1, 'welcome', 'Welcome to Our Store, James!', 'welcome_template', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), '["/sports"]', FALSE, FALSE, FALSE, NOW()),
(63, 9, 'james.t@email.com', 2, 'order_confirmation', 'Your Order #28 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), '["/order/28"]', FALSE, FALSE, FALSE, NOW()),
(64, 9, 'james.t@email.com', 3, 'order_confirmation', 'Your Order #29 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), '["/order/29"]', FALSE, FALSE, FALSE, NOW()),
(65, 9, 'james.t@email.com', 4, 'newsletter', 'Sports Equipment Sale', 'sports_sale', DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 29 DAY), '["/sports/sale"]', FALSE, FALSE, FALSE, NOW()),
(66, 9, 'james.t@email.com', 5, 'order_confirmation', 'Your Order #30 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), '["/order/30"]', FALSE, FALSE, FALSE, NOW()),
(67, 9, 'james.t@email.com', 6, 'reengagement', 'New Sports Gear', 'new_sports', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NULL, NULL, FALSE, FALSE, FALSE, NOW()),

-- User 10: Maria Garcia (AT-RISK - declining engagement)
(68, 10, 'maria.g@email.com', 1, 'welcome', '¡Bienvenida Maria!', 'welcome_template_es', DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), '["/pets"]', FALSE, FALSE, FALSE, NOW()),
(69, 10, 'maria.g@email.com', 2, 'order_confirmation', 'Your Order #31 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), '["/order/31"]', FALSE, FALSE, FALSE, NOW()),
(70, 10, 'maria.g@email.com', 3, 'order_confirmation', 'Your Order #32 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), '["/order/32"]', FALSE, FALSE, FALSE, NOW()),
(71, 10, 'maria.g@email.com', 4, 'order_confirmation', 'Your Order #33 Confirmed', 'order_confirmation', DATE_SUB(NOW(), INTERVAL 55 DAY), DATE_SUB(NOW(), INTERVAL 55 DAY), DATE_SUB(NOW(), INTERVAL 55 DAY), '["/order/33"]', FALSE, FALSE, FALSE, NOW()),
(72, 10, 'maria.g@email.com', 5, 'newsletter', 'Pet Supplies Sale', 'pet_sale', DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), NULL, NULL, FALSE, FALSE, FALSE, NOW()),
(73, 10, 'maria.g@email.com', 6, 'newsletter', 'New Pet Products', 'new_pet', DATE_SUB(NOW(), INTERVAL 40 DAY), NULL, NULL, NULL, FALSE, FALSE, FALSE, NOW()),
(74, 10, 'maria.g@email.com', 7, 'reengagement', 'We Miss You, Maria!', 'miss_you', DATE_SUB(NOW(), INTERVAL 30 DAY), NULL, NULL, NULL, FALSE, FALSE, FALSE, NOW()),
(75, 10, 'maria.g@email.com', 8, 'reengagement', 'Special Offer for Pet Lovers', 'pet_offer', DATE_SUB(NOW(), INTERVAL 20 DAY), NULL, NULL, NULL, FALSE, FALSE, FALSE, NOW()),

-- Guest emails (no user_id)
(76, NULL, 'guest1@example.com', 2, 'order_confirmation', 'Your Guest Order Confirmed', 'guest_order', DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), NULL, NULL, FALSE, FALSE, FALSE, NOW()),
(77, NULL, 'guest2@example.com', 2, 'order_confirmation', 'Your Guest Order Confirmed', 'guest_order', DATE_SUB(NOW(), INTERVAL 10 DAY), NULL, NULL, NULL, TRUE, FALSE, FALSE, NOW());

-- =====================================================
-- SMS LOGS (100+ records)
-- =====================================================
INSERT INTO `sms_logs` (`id`, `user_id`, `phone`, `campaign_id`, `message`, `sent_at`, `delivered_at`, `created_at`) VALUES

-- User 1: John Smith (High engagement)
(1, 1, '+1-212-555-0101', 1, 'Your order #1 has been shipped! Track here: https://shop.com/track/1', DATE_SUB(NOW(), INTERVAL 180 DAY), DATE_SUB(NOW(), INTERVAL 180 DAY), NOW()),
(2, 1, '+1-212-555-0101', 2, 'Flash sale! 20% off electronics today only. Shop now: https://shop.com/sale', DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY), NOW()),
(3, 1, '+1-212-555-0101', 3, 'Your order #3 has been delivered! Enjoy your purchase.', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(4, 1, '+1-212-555-0101', 4, 'New smartphones just arrived! Check them out: https://shop.com/phones', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),
(5, 1, '+1-212-555-0101', 5, 'Weekend special: Free shipping on all orders! Use code FREESHIP', DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),

-- User 2: Sarah Johnson
(6, 2, '+1-310-555-0202', 1, 'Your order #7 has shipped! Track: https://shop.com/track/7', DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(7, 2, '+1-310-555-0202', 2, 'New fashion arrivals! Check out the summer collection: https://shop.com/fashion', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(8, 2, '+1-310-555-0202', 3, 'Beauty sale! 25% off skincare. Shop now: https://shop.com/beauty', DATE_SUB(NOW(), INTERVAL 45 DAY), DATE_SUB(NOW(), INTERVAL 45 DAY), NOW()),
(9, 2, '+1-310-555-0202', 4, 'Your order #10 is out for delivery!', DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), NOW()),

-- User 3: Michael Brown
(10, 3, '+44-20-7946-0138', 1, 'Your order #11 confirmed! We\'ll update you when it ships.', DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(11, 3, '+44-20-7946-0138', 2, 'Tech deals: 15% off gaming accessories. Shop: https://shop.com/tech', DATE_SUB(NOW(), INTERVAL 70 DAY), DATE_SUB(NOW(), INTERVAL 70 DAY), NOW()),
(12, 3, '+44-20-7946-0138', 3, 'Your order #12 has shipped! Track: https://shop.com/track/12', DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),

-- User 4: Emily Davis
(13, 4, '+1-416-555-0303', 1, 'Welcome to our store! Here\'s 10% off your next order: WELCOME10', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),
(14, 4, '+1-416-555-0303', 2, 'Your order #14 has shipped! Track: https://shop.com/track/14', DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(15, 4, '+1-416-555-0303', 3, 'Beauty flash sale! 30% off today only.', DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),

-- User 5: David Wilson (AT-RISK - low SMS engagement)
(16, 5, '+1-305-555-0404', 1, 'Your order #16 confirmed!', DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),
(17, 5, '+1-305-555-0404', 2, 'Your order #17 has shipped!', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(18, 5, '+1-305-555-0404', 3, 'Auto parts sale! 20% off everything.', DATE_SUB(NOW(), INTERVAL 80 DAY), NULL, NOW()), -- Not delivered
(19, 5, '+1-305-555-0404', 4, 'We miss you! Here\'s 15% off your next order.', DATE_SUB(NOW(), INTERVAL 60 DAY), NULL, NOW()), -- Not delivered
(20, 5, '+1-305-555-0404', 5, 'Last chance: Your 15% off expires soon!', DATE_SUB(NOW(), INTERVAL 30 DAY), NULL, NOW()), -- Not delivered

-- User 6: Jessica Martinez
(21, 6, '+52-55-1234-5678', 1, '¡Bienvenida! 10% de descuento: BIENVENIDA10', DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(22, 6, '+52-55-1234-5678', 2, 'Tu pedido #19 ha sido enviado!', DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),
(23, 6, '+52-55-1234-5678', 3, 'Nuevos productos de belleza!', DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL - SMS not working)
(24, 7, '+1-617-555-0505', 1, 'Your order #20 confirmed!', DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(25, 7, '+1-617-555-0505', 2, 'Your order #21 has shipped!', DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY), NOW()),
(26, 7, '+1-617-555-0505', 3, 'Auto parts deals! Check them out.', DATE_SUB(NOW(), INTERVAL 90 DAY), NULL, NOW()), -- Failed delivery
(27, 7, '+1-617-555-0505', 4, 'Flash sale on car accessories!', DATE_SUB(NOW(), INTERVAL 80 DAY), NULL, NOW()), -- Failed delivery

-- User 8: Lisa Anderson (Very high SMS engagement)
(28, 8, '+1-206-555-0606', 1, 'Welcome! 10% off your first order: WELCOME10', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(29, 8, '+1-206-555-0606', 2, 'Your order #23 has shipped!', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(30, 8, '+1-206-555-0606', 3, 'Your order #24 is out for delivery!', DATE_SUB(NOW(), INTERVAL 75 DAY), DATE_SUB(NOW(), INTERVAL 75 DAY), NOW()),
(31, 8, '+1-206-555-0606', 4, 'Beauty sale! 25% off skincare.', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),
(32, 8, '+1-206-555-0606', 5, 'Your order #25 has been delivered!', DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),
(33, 8, '+1-206-555-0606', 6, 'New beauty arrivals! Check them out.', DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(34, 8, '+1-206-555-0606', 7, 'Your order #27 has shipped!', DATE_SUB(NOW(), INTERVAL 7 DAY), DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),

-- User 9: James Thomas
(35, 9, '+1-312-555-0707', 1, 'Welcome! Your 10% off code: SPORTS10', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),
(36, 9, '+1-312-555-0707', 2, 'Your order #28 has shipped!', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),
(37, 9, '+1-312-555-0707', 3, 'Sports equipment sale! 20% off.', DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(38, 9, '+1-312-555-0707', 4, 'Your order #30 is out for delivery!', DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK - declining SMS engagement)
(39, 10, '+34-91-123-4567', 1, '¡Bienvenida! 10% de descuento: BIENVENIDA10', DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),
(40, 10, '+34-91-123-4567', 2, 'Tu pedido #31 ha sido enviado!', DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),
(41, 10, '+34-91-123-4567', 3, 'Tu pedido #32 ha sido enviado!', DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(42, 10, '+34-91-123-4567', 4, 'Ofertas para mascotas! 15% descuento.', DATE_SUB(NOW(), INTERVAL 70 DAY), DATE_SUB(NOW(), INTERVAL 70 DAY), NOW()),
(43, 10, '+34-91-123-4567', 5, 'Nuevos productos para gatos!', DATE_SUB(NOW(), INTERVAL 50 DAY), NULL, NOW()), -- Not opened/delivered
(44, 10, '+34-91-123-4567', 6, 'Te extrañamos! 20% descuento.', DATE_SUB(NOW(), INTERVAL 30 DAY), NULL, NOW()); -- Not opened/delivered

-- =====================================================
-- PUSH NOTIFICATION LOGS (80+ records)
-- =====================================================
INSERT INTO `push_logs` (`id`, `user_id`, `device_token`, `campaign_id`, `title`, `body`, `data`, `sent_at`, `opened_at`, `created_at`) VALUES

-- User 1: John Smith
(1, 1, 'device_token_1_abc', 1, 'Your Order Shipped!', 'Order #1 is on its way', '{"order_id": 1, "type": "shipping"}', DATE_SUB(NOW(), INTERVAL 180 DAY), DATE_SUB(NOW(), INTERVAL 180 DAY), NOW()),
(2, 1, 'device_token_1_abc', 2, 'Flash Sale!', '20% off electronics - today only', '{"sale": "electronics", "discount": 20}', DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY), NOW()),
(3, 1, 'device_token_1_abc', 3, 'Price Drop Alert', 'The item in your cart is now 15% off', '{"product_id": 5, "discount": 15}', DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 79 DAY), NOW()),
(4, 1, 'device_token_1_abc', 4, 'New Arrivals', 'Check out the latest electronics', '{"category": "electronics"}', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),
(5, 1, 'device_token_1_abc', 5, 'Weekend Special', 'Free shipping on all orders', '{"code": "FREESHIP"}', DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 29 DAY), NOW()),

-- User 2: Sarah Johnson
(6, 2, 'device_token_2_def', 1, 'Your Order Shipped!', 'Order #7 is on its way', '{"order_id": 7}', DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(7, 2, 'device_token_2_def', 2, 'New Fashion Alert', 'Summer collection just dropped', '{"category": "fashion"}', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 89 DAY), NOW()),
(8, 2, 'device_token_2_def', 3, 'Beauty Sale', '25% off skincare products', '{"category": "beauty"}', DATE_SUB(NOW(), INTERVAL 45 DAY), DATE_SUB(NOW(), INTERVAL 45 DAY), NOW()),

-- User 3: Michael Brown
(9, 3, 'device_token_3_ghi', 1, 'Order Confirmed', 'Your order #11 is confirmed', '{"order_id": 11}', DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(10, 3, 'device_token_3_ghi', 2, 'Tech Deal', '15% off gaming accessories', '{"category": "gaming"}', DATE_SUB(NOW(), INTERVAL 70 DAY), DATE_SUB(NOW(), INTERVAL 70 DAY), NOW()),

-- User 4: Emily Davis
(11, 4, 'device_token_4_jkl', 1, 'Welcome!', 'Thanks for joining. Here\'s 10% off', '{"code": "WELCOME10"}', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),
(12, 4, 'device_token_4_jkl', 2, 'Your Order Shipped', 'Order #14 is on its way', '{"order_id": 14}', DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),

-- User 5: David Wilson (AT-RISK - low push engagement)
(13, 5, 'device_token_5_mno', 1, 'Order Confirmed', 'Your order #16 is confirmed', '{"order_id": 16}', DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),
(14, 5, 'device_token_5_mno', 2, 'Your Order Shipped', 'Order #17 is on its way', '{"order_id": 17}', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(15, 5, 'device_token_5_mno', 3, 'Auto Parts Sale', '20% off everything', '{"category": "automotive"}', DATE_SUB(NOW(), INTERVAL 80 DAY), NULL, NOW()),
(16, 5, 'device_token_5_mno', 4, 'We Miss You', 'Come back for 15% off', '{"code": "MISSYOU15"}', DATE_SUB(NOW(), INTERVAL 60 DAY), NULL, NOW()),
(17, 5, 'device_token_5_mno', 5, 'Last Chance', 'Your 15% off expires soon', '{"expires": "soon"}', DATE_SUB(NOW(), INTERVAL 30 DAY), NULL, NOW()),

-- User 6: Jessica Martinez
(18, 6, 'device_token_6_pqr', 1, '¡Bienvenida!', '10% de descuento para ti', '{"code": "BIENVENIDA10"}', DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),
(19, 6, 'device_token_6_pqr', 2, 'Pedido Enviado', 'Tu pedido #19 va en camino', '{"order_id": 19}', DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL - push not working)
(20, 7, 'device_token_7_stu', 1, 'Order Confirmed', 'Your order #20 is confirmed', '{"order_id": 20}', DATE_SUB(NOW(), INTERVAL 150 DAY), DATE_SUB(NOW(), INTERVAL 150 DAY), NOW()),
(21, 7, 'device_token_7_stu', 2, 'Order Shipped', 'Your order #21 is on its way', '{"order_id": 21}', DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY), NOW()),
(22, 7, 'device_token_7_stu', 3, 'Auto Deals', 'Check out our latest offers', '{"category": "automotive"}', DATE_SUB(NOW(), INTERVAL 90 DAY), NULL, NOW()),
(23, 7, 'device_token_7_stu', 4, 'Flash Sale', '30% off car accessories', '{"discount": 30}', DATE_SUB(NOW(), INTERVAL 80 DAY), NULL, NOW()),

-- User 8: Lisa Anderson (Very high push engagement)
(24, 8, 'device_token_8_vwx', 1, 'Welcome!', '10% off your first order', '{"code": "WELCOME10"}', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(25, 8, 'device_token_8_vwx', 2, 'Order Shipped', 'Your order #23 is on its way', '{"order_id": 23}', DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), NOW()),
(26, 8, 'device_token_8_vwx', 3, 'Beauty Alert', 'New skincare just arrived', '{"category": "beauty"}', DATE_SUB(NOW(), INTERVAL 75 DAY), DATE_SUB(NOW(), INTERVAL 74 DAY), NOW()),
(27, 8, 'device_token_8_vwx', 4, 'Price Drop', 'Item in your cart is now 20% off', '{"product_id": 51}', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),
(28, 8, 'device_token_8_vwx', 5, 'Order Delivered', 'Your order #25 has arrived', '{"order_id": 25}', DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), NOW()),
(29, 8, 'device_token_8_vwx', 6, 'New Collection', 'Check out our new arrivals', '{"type": "new"}', DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 39 DAY), NOW()),
(30, 8, 'device_token_8_vwx', 7, 'Your Order Shipped', 'Order #27 is on its way', '{"order_id": 27}', DATE_SUB(NOW(), INTERVAL 7 DAY), DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),

-- User 9: James Thomas
(31, 9, 'device_token_9_yza', 1, 'Welcome!', '10% off sports gear', '{"code": "SPORTS10"}', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),
(32, 9, 'device_token_9_yza', 2, 'Order Shipped', 'Your order #28 is on its way', '{"order_id": 28}', DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), NOW()),
(33, 9, 'device_token_9_yza', 3, 'Sports Sale', '20% off everything', '{"category": "sports"}', DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK - declining push engagement)
(34, 10, 'device_token_10_bcd', 1, '¡Bienvenida!', '10% de descuento', '{"code": "BIENVENIDA10"}', DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),
(35, 10, 'device_token_10_bcd', 2, 'Pedido Enviado', 'Tu pedido #31 va en camino', '{"order_id": 31}', DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), NOW()),
(36, 10, 'device_token_10_bcd', 3, 'Pedido Enviado', 'Tu pedido #32 va en camino', '{"order_id": 32}', DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), NOW()),
(37, 10, 'device_token_10_bcd', 4, 'Ofertas para Mascotas', '15% descuento en todo', '{"category": "pets"}', DATE_SUB(NOW(), INTERVAL 70 DAY), NULL, NOW()),
(38, 10, 'device_token_10_bcd', 5, 'Nuevos Productos', 'Productos para gatos disponibles', '{"category": "cats"}', DATE_SUB(NOW(), INTERVAL 50 DAY), NULL, NOW());

-- =====================================================
-- SUPPORT TICKETS (50+ records) - CORRECTED with valid user_ids
-- =====================================================
INSERT INTO `support_tickets` (`id`, `ticket_number`, `user_id`, `order_id`, `subject`, `description`, `category`, `priority`, `status`, `assigned_to`, `resolved_at`, `closed_at`, `created_at`, `updated_at`) VALUES

-- User 1: John Smith (Platinum, few tickets)
(1, 'TKT-2024-0001', 1, 3, 'Delivery delay on mattress', 'My memory foam mattress order #3 was supposed to arrive yesterday but tracking shows it\'s still in transit. Need update.', 'shipping', 'medium', 'resolved', 2, DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(2, 'TKT-2024-0002', 1, 6, 'Headphones not charging', 'The wireless headphones I received are not charging properly. LED light doesn\'t turn on when plugged in.', 'product_issue', 'high', 'resolved', 2, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 2: Sarah Johnson (Gold, occasional issues)
(3, 'TKT-2024-0003', 2, 8, 'Wrong shade of lipstick', 'I ordered Nude lipstick but received Red instead. Need replacement.', 'wrong_item', 'medium', 'resolved', 3, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 18 DAY), NOW()),
(4, 'TKT-2024-0004', 2, 9, 'Return request for shoes', 'The running shoes are too small. I need to return for size 43.', 'return', 'low', 'closed', 3, DATE_SUB(NOW(), INTERVAL 8 DAY), DATE_SUB(NOW(), INTERVAL 8 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(5, 'TKT-2024-0005', 2, 10, 'Discount code not working', 'My SAVE20 code is showing as invalid even though I received it via email.', 'billing', 'medium', 'resolved', 3, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),

-- User 3: Michael Brown (Silver, tech issues)
(6, 'TKT-2024-0006', 3, 11, 'Phone screen protector peeling', 'The screen protector I applied is peeling at the edges after 2 weeks.', 'product_quality', 'low', 'resolved', 4, DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 35 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), NOW()),
(7, 'TKT-2024-0007', 3, 12, 'Headphones connection issue', 'Bluetooth keeps dropping every few minutes. Very frustrating.', 'technical', 'high', 'resolved', 4, DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(8, 'TKT-2024-0008', 3, 13, 'Fitness tracker not syncing', 'My new fitness tracker won\'t sync with the mobile app. Tried reinstalling.', 'technical', 'medium', 'open', 4, NULL, NULL, DATE_SUB(NOW(), INTERVAL 2 DAY), NOW()),

-- User 4: Emily Davis (New user, many questions)
(9, 'TKT-2024-0009', 4, 14, 'Size chart question', 'I\'m unsure which size to order for the summer dress. My measurements are 32-26-34.', 'product_info', 'low', 'resolved', 5, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(10, 'TKT-2024-0010', 4, 15, 'Shipping to Canada', 'How long does shipping to Toronto typically take?', 'shipping', 'low', 'closed', 5, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),

-- User 5: David Wilson (AT-RISK - multiple complaints)
(11, 'TKT-2024-0011', 5, 16, 'Phone arrived with scratches', 'My new smartphone has scratches on the screen right out of the box!', 'damaged', 'urgent', 'resolved', 6, DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 100 DAY), DATE_SUB(NOW(), INTERVAL 105 DAY), NOW()),
(12, 'TKT-2024-0012', 5, 17, 'Shoes wrong size', 'Ordered size 42 but received size 40. Need exchange urgently.', 'wrong_item', 'high', 'resolved', 6, DATE_SUB(NOW(), INTERVAL 85 DAY), DATE_SUB(NOW(), INTERVAL 85 DAY), DATE_SUB(NOW(), INTERVAL 88 DAY), NOW()),
(13, 'TKT-2024-0013', 5, 18, 'Robot vacuum not working', 'Vacuum stops after 2 minutes and shows error E4. Very disappointed.', 'product_issue', 'high', 'resolved', 6, DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 63 DAY), NOW()),
(14, 'TKT-2024-0014', 5, NULL, 'Refund not processed', 'I returned items 3 weeks ago but still no refund.', 'billing', 'high', 'open', 6, NULL, NULL, DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),

-- User 6: Jessica Martinez (New, pre-sales questions)
(15, 'TKT-2024-0015', 6, NULL, 'Product authenticity question', 'Are your beauty products 100% authentic? I\'ve had issues with fakes elsewhere.', 'product_info', 'low', 'resolved', 7, DATE_SUB(NOW(), INTERVAL 9 DAY), DATE_SUB(NOW(), INTERVAL 9 DAY), DATE_SUB(NOW(), INTERVAL 11 DAY), NOW()),
(16, 'TKT-2024-0016', 6, 19, 'Lipstick melted during shipping', 'My lipstick arrived melted due to heat. Can I get a replacement?', 'damaged', 'medium', 'resolved', 7, DATE_SUB(NOW(), INTERVAL 4 DAY), DATE_SUB(NOW(), INTERVAL 4 DAY), DATE_SUB(NOW(), INTERVAL 6 DAY), NOW()),

-- User 7: Robert Taylor (CRITICAL - many old complaints)
(17, 'TKT-2024-0017', 7, 20, 'Battery dead on arrival', 'Car battery was completely dead. Car wouldn\'t start.', 'damaged', 'urgent', 'resolved', 8, DATE_SUB(NOW(), INTERVAL 140 DAY), DATE_SUB(NOW(), INTERVAL 140 DAY), DATE_SUB(NOW(), INTERVAL 145 DAY), NOW()),
(18, 'TKT-2024-0018', 7, 21, 'Dash cam not recording', 'Dash cam says "SD card error" even with new card.', 'product_issue', 'high', 'resolved', 8, DATE_SUB(NOW(), INTERVAL 115 DAY), DATE_SUB(NOW(), INTERVAL 115 DAY), DATE_SUB(NOW(), INTERVAL 118 DAY), NOW()),
(19, 'TKT-2024-0019', 7, 22, 'Tire inflator gauge broken', 'Pressure gauge is stuck at 0 and won\'t move.', 'product_quality', 'medium', 'closed', 8, DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 90 DAY), DATE_SUB(NOW(), INTERVAL 95 DAY), NOW()),
(20, 'TKT-2024-0020', 7, NULL, 'Account login issues', 'Can\'t login to my account since last week. Password reset not working.', 'technical', 'high', 'resolved', 8, DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 52 DAY), NOW()),

-- User 8: Lisa Anderson (Very Active, few issues)
(21, 'TKT-2024-0021', 8, 23, 'Cream gave me rash', 'The anti-aging cream caused skin irritation. Need to return.', 'product_reaction', 'high', 'resolved', 9, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 18 DAY), NOW()),
(22, 'TKT-2024-0022', 8, 25, 'Handbag strap broken', 'Strap broke after just 2 weeks of normal use.', 'product_quality', 'medium', 'resolved', 9, DATE_SUB(NOW(), INTERVAL 8 DAY), DATE_SUB(NOW(), INTERVAL 8 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), NOW()),

-- User 9: James Thomas (Sports enthusiast, occasional issues)
(23, 'TKT-2024-0023', 9, 28, 'Tent missing poles', 'Received camping tent but poles are missing from package.', 'missing_parts', 'urgent', 'resolved', 10, DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 25 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY), NOW()),
(24, 'TKT-2024-0024', 9, 29, 'Tennis racket grip issue', 'Grip is sliding off during play. Not properly attached.', 'product_quality', 'medium', 'resolved', 10, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),

-- User 10: Maria Garcia (AT-RISK - pet product issues)
(25, 'TKT-2024-0025', 10, 31, 'Cat tree unstable', 'Cat tree wobbles and feels unsafe. My cat won\'t use it.', 'product_quality', 'medium', 'resolved', 1, DATE_SUB(NOW(), INTERVAL 70 DAY), DATE_SUB(NOW(), INTERVAL 70 DAY), DATE_SUB(NOW(), INTERVAL 75 DAY), NOW()),
(26, 'TKT-2024-0026', 10, 32, 'Lipstick color wrong', 'Ordered Nude but received Pink. Need correct shade.', 'wrong_item', 'low', 'closed', 1, DATE_SUB(NOW(), INTERVAL 55 DAY), DATE_SUB(NOW(), INTERVAL 55 DAY), DATE_SUB(NOW(), INTERVAL 58 DAY), NOW()),
(27, 'TKT-2024-0027', 10, 33, 'Shoes sizing issue', 'Shoes run very small. Need exchange for size 42.', 'sizing', 'low', 'resolved', 1, DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 45 DAY), NOW()),

-- Additional tickets for volume
(28, 'TKT-2024-0028', 1, NULL, 'Warranty question', 'How long is the warranty on electronics?', 'product_info', 'low', 'closed', 2, DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 50 DAY), DATE_SUB(NOW(), INTERVAL 52 DAY), NOW()),
(29, 'TKT-2024-0029', 2, 7, 'Return label not working', 'The return label PDF won\'t open. Please resend.', 'return', 'low', 'resolved', 3, DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 42 DAY), NOW()),
(30, 'TKT-2024-0030', 3, NULL, 'Gift card balance', 'Can I check my gift card balance online?', 'billing', 'low', 'closed', 4, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 32 DAY), NOW()),
(31, 'TKT-2024-0031', 4, NULL, 'International shipping', 'Do you ship to PO boxes in Canada?', 'shipping', 'low', 'closed', 5, DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(32, 'TKT-2024-0032', 5, 16, 'Phone replacement status', 'What\'s the status of my replacement phone?', 'order_status', 'medium', 'open', 6, NULL, NULL, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW()),
(33, 'TKT-2024-0033', 6, NULL, 'Ingredients list', 'Can you provide full ingredients for Vitamin C serum?', 'product_info', 'low', 'resolved', 7, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 17 DAY), NOW()),
(34, 'TKT-2024-0034', 7, 20, 'Battery return process', 'How do I return the defective battery?', 'return', 'medium', 'closed', 8, DATE_SUB(NOW(), INTERVAL 130 DAY), DATE_SUB(NOW(), INTERVAL 130 DAY), DATE_SUB(NOW(), INTERVAL 135 DAY), NOW()),
(35, 'TKT-2024-0035', 8, 24, 'Shipping speed complaint', 'Order taking too long to arrive. It\'s been 2 weeks.', 'shipping', 'medium', 'resolved', 9, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 14 DAY), NOW()),
(36, 'TKT-2024-0036', 9, 30, 'Assembly instructions', 'Treadmill assembly instructions are missing. Can you email PDF?', 'missing_parts', 'low', 'resolved', 10, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 7 DAY), NOW()),
(37, 'TKT-2024-0037', 10, NULL, 'Pet food ingredients', 'Is the dog food grain-free?', 'product_info', 'low', 'closed', 1, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 32 DAY), NOW()),

-- Additional tickets for more volume
(38, 'TKT-2024-0038', 1, 2, 'Wrong color delivered', 'Ordered black headphones but received white ones.', 'wrong_item', 'medium', 'resolved', 2, DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 120 DAY), DATE_SUB(NOW(), INTERVAL 125 DAY), NOW()),
(39, 'TKT-2024-0039', 2, 5, 'Package damaged', 'Box arrived with visible damage, but product seems ok.', 'shipping', 'low', 'closed', 3, DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 80 DAY), DATE_SUB(NOW(), INTERVAL 82 DAY), NOW()),
(40, 'TKT-2024-0040', 3, 8, 'Billing question', 'Was charged twice for the same order.', 'billing', 'high', 'resolved', 4, DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 60 DAY), DATE_SUB(NOW(), INTERVAL 62 DAY), NOW()),
(41, 'TKT-2024-0041', 4, 12, 'Exchange request', 'Want to exchange for different size.', 'return', 'low', 'resolved', 5, DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 42 DAY), NOW()),
(42, 'TKT-2024-0042', 5, 15, 'Missing item', 'Order arrived missing one item.', 'missing_parts', 'high', 'resolved', 6, DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 30 DAY), DATE_SUB(NOW(), INTERVAL 32 DAY), NOW()),
(43, 'TKT-2024-0043', 6, 18, 'Product expiration', 'Received product expiring next month.', 'product_quality', 'medium', 'resolved', 7, DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 20 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY), NOW()),
(44, 'TKT-2024-0044', 7, 21, 'Wrong tracking number', 'Tracking number doesn\'t work.', 'shipping', 'low', 'resolved', 8, DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 15 DAY), DATE_SUB(NOW(), INTERVAL 17 DAY), NOW()),
(45, 'TKT-2024-0045', 8, 24, 'Subscription question', 'How to cancel subscription?', 'billing', 'medium', 'resolved', 9, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY), NOW()),
(46, 'TKT-2024-0046', 9, 27, 'Assembly help', 'Need help assembling product.', 'product_info', 'low', 'closed', 10, DATE_SUB(NOW(), INTERVAL 8 DAY), DATE_SUB(NOW(), INTERVAL 8 DAY), DATE_SUB(NOW(), INTERVAL 9 DAY), NOW()),
(47, 'TKT-2024-0047', 10, 30, 'Return label request', 'Need return label for wrong size.', 'return', 'low', 'resolved', 1, DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 5 DAY), DATE_SUB(NOW(), INTERVAL 6 DAY), NOW()),
(48, 'TKT-2024-0048', 1, 4, 'Price adjustment', 'Price dropped after purchase, can I get refund?', 'billing', 'medium', 'resolved', 2, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 4 DAY), NOW()),
(49, 'TKT-2024-0049', 3, 9, 'Compatibility question', 'Will this work with my device?', 'product_info', 'low', 'closed', 4, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY), NOW()),
(50, 'TKT-2024-0050', 6, 17, 'Gift message request', 'Need to add gift message to order.', 'other', 'low', 'resolved', 7, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY), NOW());

-- =====================================================
-- TICKET MESSAGES (150+ messages)
-- =====================================================
INSERT INTO `ticket_messages` (`id`, `ticket_id`, `user_id`, `message`, `is_staff`, `attachments`, `read_at`, `created_at`) VALUES

-- Ticket 1: Delivery delay on mattress
(1, 1, 1, 'My mattress order is delayed. Can you check what\'s happening?', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY)),
(2, 1, 5, 'Hi John, let me check your tracking number. One moment please.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY)),
(3, 1, 5, 'I see your package is at the local distribution center. Should arrive tomorrow.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY)),
(4, 1, 1, 'Thank you for the update!', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 27 DAY), DATE_SUB(NOW(), INTERVAL 27 DAY)),

-- Ticket 2: Headphones not charging
(5, 2, 1, 'Headphones won\'t charge at all. Tried different cables.', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY)),
(6, 2, 5, 'I\'m sorry to hear that. Have you tried a hard reset?', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY)),
(7, 2, 1, 'Yes, followed the manual. Still not working.', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY)),
(8, 2, 5, 'We\'ll send a replacement. Please return the defective unit.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 10 DAY), DATE_SUB(NOW(), INTERVAL 10 DAY)),
(9, 2, 1, 'Great, thank you!', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 9 DAY), DATE_SUB(NOW(), INTERVAL 9 DAY)),

-- Ticket 3: Wrong shade of lipstick
(10, 3, 2, 'Received wrong lipstick shade. Need replacement.', FALSE, '{"image": "lipstick_wrong.jpg"}', DATE_SUB(NOW(), INTERVAL 18 DAY), DATE_SUB(NOW(), INTERVAL 18 DAY)),
(11, 3, 6, 'Sorry for the mistake. We\'ll send the correct shade.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 18 DAY), DATE_SUB(NOW(), INTERVAL 18 DAY)),
(12, 3, 2, 'Do I need to return the wrong one?', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 17 DAY), DATE_SUB(NOW(), INTERVAL 17 DAY)),
(13, 3, 6, 'No need, please keep it as our apology.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 17 DAY), DATE_SUB(NOW(), INTERVAL 17 DAY)),

-- Ticket 5: Discount code not working
(14, 5, 2, 'My SAVE20 code isn\'t working at checkout.', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY)),
(15, 5, 6, 'Let me check. What\'s the code you\'re using?', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY)),
(16, 5, 2, 'SAVE20JESSICA - it\'s from your email.', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY)),
(17, 5, 6, 'Found the issue. It expired yesterday. Let me create a new one for you.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY)),
(18, 5, 6, 'Use SAVE25JESSICA for 25% off, valid for 7 days.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 3 DAY), DATE_SUB(NOW(), INTERVAL 3 DAY)),
(19, 5, 2, 'Thank you so much!', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),

-- Ticket 8: Fitness tracker not syncing (open)
(20, 8, 3, 'New fitness tracker won\'t sync. Help!', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(21, 8, 7, 'Hi Michael, have you tried restarting your phone?', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(22, 8, 3, 'Yes, multiple times. Also reinstalled app.', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 2 DAY), DATE_SUB(NOW(), INTERVAL 2 DAY)),
(23, 8, 7, 'Let me escalate this to our tech team.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),

-- Ticket 11: Phone arrived with scratches (urgent)
(24, 11, 5, 'This is unacceptable! New phone has scratches!', FALSE, '{"images": ["scratch1.jpg", "scratch2.jpg"]}', DATE_SUB(NOW(), INTERVAL 105 DAY), DATE_SUB(NOW(), INTERVAL 105 DAY)),
(25, 11, 9, 'I completely understand your frustration. Let me help.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 105 DAY), DATE_SUB(NOW(), INTERVAL 105 DAY)),
(26, 11, 9, 'We\'ll send a replacement immediately. Return label attached.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 105 DAY), DATE_SUB(NOW(), INTERVAL 105 DAY)),
(27, 11, 5, 'When will replacement arrive?', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 104 DAY), DATE_SUB(NOW(), INTERVAL 104 DAY)),
(28, 11, 9, '2-3 business days with express shipping.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 104 DAY), DATE_SUB(NOW(), INTERVAL 104 DAY)),

-- Ticket 14: Refund not processed (open - high risk)
(29, 14, 5, 'Still waiting for my refund after 3 weeks!', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 7 DAY), DATE_SUB(NOW(), INTERVAL 7 DAY)),
(30, 14, 9, 'I apologize for the delay. Let me check your account.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 7 DAY), DATE_SUB(NOW(), INTERVAL 7 DAY)),
(31, 14, 9, 'I see the refund was processed but may take 5-7 business days to appear.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 6 DAY), DATE_SUB(NOW(), INTERVAL 6 DAY)),
(32, 14, 5, 'It\'s been 6 days since you said that. Still nothing!', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 1 DAY), DATE_SUB(NOW(), INTERVAL 1 DAY)),

-- Ticket 21: Cream gave me rash
(33, 21, 8, 'Broke out in rash after using anti-aging cream.', FALSE, '{"image": "rash.jpg"}', DATE_SUB(NOW(), INTERVAL 18 DAY), DATE_SUB(NOW(), INTERVAL 18 DAY)),
(34, 21, 12, 'So sorry to hear that. Stop using immediately.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 18 DAY), DATE_SUB(NOW(), INTERVAL 18 DAY)),
(35, 21, 12, 'We\'ll process a full refund. Do you need medical attention?', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 18 DAY), DATE_SUB(NOW(), INTERVAL 18 DAY)),
(36, 21, 8, 'No, it\'s mild. Just want my money back.', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 17 DAY), DATE_SUB(NOW(), INTERVAL 17 DAY)),
(37, 21, 12, 'Refund processed. Please accept our sincere apologies.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 17 DAY), DATE_SUB(NOW(), INTERVAL 17 DAY)),

-- Ticket 23: Tent missing poles (urgent)
(38, 23, 9, 'Camping trip this weekend and tent has no poles!', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY)),
(39, 23, 13, 'Oh no! Let me expedite replacement poles to you.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY)),
(40, 23, 13, 'Express shipping arranged. Should arrive tomorrow.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 28 DAY), DATE_SUB(NOW(), INTERVAL 28 DAY)),
(41, 23, 9, 'You saved my camping trip! Thank you!', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 26 DAY), DATE_SUB(NOW(), INTERVAL 26 DAY)),

-- Additional messages for volume
(42, 4, 2, 'Shoes are size 40, I need 42. How to return?', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY)),
(43, 4, 6, 'Print the return label from your account.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 12 DAY), DATE_SUB(NOW(), INTERVAL 12 DAY)),
(44, 6, 3, 'Screen protector peeling after 2 weeks.', FALSE, '{"image": "peeling.jpg"}', DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY)),
(45, 6, 7, 'We\'ll send a replacement. Quality issue noted.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 40 DAY), DATE_SUB(NOW(), INTERVAL 40 DAY)),
(46, 7, 3, 'Bluetooth keeps disconnecting every 5 minutes.', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 22 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY)),
(47, 7, 7, 'Try resetting to factory defaults.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 22 DAY), DATE_SUB(NOW(), INTERVAL 22 DAY)),
(48, 7, 3, 'Still happening. Might be defective.', FALSE, NULL, DATE_SUB(NOW(), INTERVAL 21 DAY), DATE_SUB(NOW(), INTERVAL 21 DAY)),
(49, 7, 7, 'Okay, we\'ll process replacement.', TRUE, NULL, DATE_SUB(NOW(), INTERVAL 21 DAY), DATE_SUB(NOW(), INTERVAL 21 DAY));

-- =====================================================
-- CUSTOMER FEEDBACK (80+ reviews)
-- =====================================================
INSERT INTO `customer_feedback` (`id`, `user_id`, `feedbackable_type`, `feedbackable_id`, `rating`, `review_title`, `review_text`, `pros`, `cons`, `images`, `verified_purchase`, `is_approved`, `submitted_at`, `created_at`, `updated_at`) VALUES

-- Product Reviews
(1, 1, 'Product', 1, 5, 'Best smartphone ever!', 'The camera quality is amazing and battery life is excellent. Totally worth the price.', 'Great camera, long battery, fast processor', 'A bit heavy', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 30 DAY), NOW(), NOW()),
(2, 1, 'Product', 21, 4, 'Comfortable mattress', 'Very comfortable and supportive. Sleep quality improved.', 'Good support, comfortable', 'Slight chemical smell first week', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW(), NOW()),
(3, 1, 'Product', 35, 5, 'Great mountain bike', 'Excellent quality bike. Shifts smoothly and brakes are responsive.', 'Smooth shifting, great brakes', 'Assembly took time', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW(), NOW()),

(4, 2, 'Product', 12, 5, 'Beautiful dress!', 'Perfect for summer weddings. Material is high quality.', 'Beautiful design, good fabric', 'Runs slightly small', '{"image": "dress_review.jpg"}', TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 28 DAY), NOW(), NOW()),
(5, 2, 'Product', 13, 4, 'Stylish sneakers', 'Very comfortable and stylish. Get lots of compliments.', 'Comfortable, stylish', 'Slightly narrow', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW(), NOW()),
(6, 2, 'Product', 17, 5, 'Love this handbag!', 'Perfect size and great quality leather. Worth every penny.', 'Quality leather, spacious', 'None', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW(), NOW()),
(7, 2, 'Product', 51, 4, 'Good cream', 'Skin feels smoother after 2 weeks. Will buy again.', 'Works well, nice texture', 'Expensive', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW(), NOW()),

(8, 3, 'Product', 6, 5, 'Amazing console', 'Graphics are incredible and loading times are super fast.', 'Fast loading, great graphics', 'Limited exclusive games', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 35 DAY), NOW(), NOW()),
(9, 3, 'Product', 33, 4, 'Good dumbbell set', 'Solid build quality. Perfect for home gym.', 'Sturdy, good grip', 'Takes up space', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW(), NOW()),
(10, 3, 'Product', 10, 5, 'Crystal clear monitor', 'Colors are vibrant and 4K resolution is amazing for work.', 'Great colors, sharp image', 'Stand could be better', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW(), NOW()),

(11, 4, 'Product', 52, 5, 'Skin is glowing!', 'Vitamin C serum made my skin look brighter in just 1 week.', 'Works fast, nice texture', 'Strong smell', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 8 DAY), NOW(), NOW()),
(12, 4, 'Product', 91, 5, 'Best coffee ever', 'Rich flavor and aromatic. Better than store bought.', 'Fresh, aromatic', 'Pricey', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 2 DAY), NOW(), NOW()),

(13, 5, 'Product', 1, 2, 'Disappointed', 'Phone had scratches out of box. Replacement process was slow.', 'Good specs', 'Poor quality control, slow service', '{"image": "scratch_review.jpg"}', TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 95 DAY), NOW(), NOW()),
(14, 5, 'Product', 13, 3, 'Wrong size sent', 'Ordered 42, got 40. Had to wait for exchange.', 'Good shoes', 'Sizing issues', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 80 DAY), NOW(), NOW()),
(15, 5, 'Product', 29, 2, 'Robot vacuum fails', 'Stops working after 2 minutes. Support was unhelpful.', 'Looks nice', 'Doesn\'t work, poor support', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 55 DAY), NOW(), NOW()),

(16, 6, 'Product', 53, 5, 'Great brush set', 'Soft bristles and applies makeup perfectly. Love it!', 'Soft, professional quality', 'None', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 7 DAY), NOW(), NOW()),
(17, 6, 'Product', 57, 4, 'Pretty colors', 'Nice pigmentation and long lasting. Will buy more.', 'Good color, long lasting', 'Slightly drying', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 5 DAY), NOW(), NOW()),

(18, 7, 'Product', 71, 1, 'Dead on arrival', 'Battery was completely dead. Very disappointed.', 'None', 'Didn\'t work, poor service', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 140 DAY), NOW(), NOW()),
(19, 7, 'Product', 79, 2, 'Dash cam issues', 'Keeps showing SD card error. Waste of money.', 'Compact size', 'Unreliable', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 110 DAY), NOW(), NOW()),

(20, 8, 'Product', 51, 3, 'Caused rash', 'Broke out in rash after using this cream. Had to return.', 'Nice packaging', 'Caused irritation', '{"image": "rash_review.jpg"}', TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW(), NOW()),
(21, 8, 'Product', 59, 5, 'Great toothbrush', 'Teeth feel much cleaner than manual brushing. Love the timer.', 'Cleans well, timer feature', 'Charger bulky', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW(), NOW()),
(22, 8, 'Product', 100, 5, 'Perfect gift', 'Bought as gift and they loved it. Great presentation.', 'Beautiful packaging, good wine', 'Pricey', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 2 DAY), NOW(), NOW()),

(23, 9, 'Product', 34, 4, 'Good tent', 'Easy to set up and kept us dry during rain. Good value.', 'Waterproof, easy setup', 'Slightly heavy', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW(), NOW()),
(24, 9, 'Product', 32, 5, 'Great treadmill', 'Quiet operation and solid build. Perfect for home gym.', 'Quiet, sturdy', 'Assembly took time', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW(), NOW()),

(25, 10, 'Product', 82, 3, 'Cat tree wobbly', 'My cat won\'t use it because it\'s unstable. Disappointed.', 'Looks nice', 'Unstable', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 70 DAY), NOW(), NOW()),
(26, 10, 'Product', 89, 5, 'Cat loves these!', 'My cat plays with these toys for hours. Great value.', 'Durable, cat loves them', 'None', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 45 DAY), NOW(), NOW()),

-- Order Reviews
(27, 1, 'Order', 6, 5, 'Fast shipping', 'Order arrived earlier than expected. Well packaged.', 'Fast shipping, good packaging', NULL, NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 25 DAY), NOW(), NOW()),
(28, 2, 'Order', 10, 4, 'Good experience', 'Everything arrived as described. Will shop again.', 'Good products', 'Shipping could be faster', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 15 DAY), NOW(), NOW()),
(29, 3, 'Order', 13, 5, 'Great service', 'Customer service helped with my issue quickly.', 'Good support', NULL, NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 10 DAY), NOW(), NOW()),
(30, 5, 'Order', 18, 2, 'Problematic order', 'Had multiple issues with this order. Frustrating.', 'None', 'Wrong items, slow resolution', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 60 DAY), NOW(), NOW()),

-- Additional reviews for volume
(31, 1, 'Product', 3, 5, 'Great headphones', 'Excellent sound quality and noise cancellation.', 'Sound quality, comfort', 'Battery life average', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW(), NOW()),
(32, 2, 'Product', 57, 5, 'Perfect lipstick', 'Stays on all day and color is beautiful.', 'Long lasting, pretty color', NULL, NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 8 DAY), NOW(), NOW()),
(33, 3, 'Product', 9, 5, 'Great keyboard', 'Typing feels amazing and RGB looks cool.', 'Responsive, good build', 'Loud for office', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 12 DAY), NOW(), NOW()),
(34, 4, 'Product', 56, 4, 'Good moisturizer', 'Keeps skin hydrated without feeling greasy.', 'Lightweight, moisturizing', 'Scent could be better', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 6 DAY), NOW(), NOW()),
(35, 6, 'Product', 13, 4, 'Comfy shoes', 'Very comfortable for daily wear. Good quality.', 'Comfortable, stylish', 'Run slightly small', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 2 DAY), NOW(), NOW()),
(36, 8, 'Product', 96, 5, 'Delicious honey', 'Pure and tasty. Great for tea and cooking.', 'Pure, delicious', 'None', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 7 DAY), NOW(), NOW()),
(37, 9, 'Product', 38, 4, 'Good tracker', 'Tracks steps and sleep accurately. Battery lasts week.', 'Accurate, good battery', 'App could be better', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 3 DAY), NOW(), NOW()),
(38, 10, 'Product', 84, 4, 'Good litter box', 'Keeps odor contained and easy to clean.', 'Odor control, easy clean', 'A bit small', NULL, TRUE, TRUE, DATE_SUB(NOW(), INTERVAL 20 DAY), NOW(), NOW());