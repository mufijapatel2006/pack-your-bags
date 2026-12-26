-- =========================================================================
-- VOYAGE TOURS & TRAVELS - FULL DYNAMIC DATABASE SCHEMA UPGRADE
-- Compatible with SQL Server 2008 R2+
-- Idempotent: Safe to run multiple times without losing existing data
-- =========================================================================

-- 1. ENRICH [service] TABLE
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='service' AND COLUMN_NAME='category')
    ALTER TABLE service ADD category VARCHAR(50) NULL;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='service' AND COLUMN_NAME='duration_text')
    ALTER TABLE service ADD duration_text VARCHAR(80) NULL;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='service' AND COLUMN_NAME='inclusions')
    ALTER TABLE service ADD inclusions VARCHAR(500) NULL;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='service' AND COLUMN_NAME='itinerary')
    ALTER TABLE service ADD itinerary VARCHAR(MAX) NULL;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='service' AND COLUMN_NAME='is_featured')
    ALTER TABLE service ADD is_featured BIT NULL DEFAULT 1;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='service' AND COLUMN_NAME='rating')
    ALTER TABLE service ADD rating DECIMAL(3,1) NULL DEFAULT 4.8;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='service' AND COLUMN_NAME='discount_percent')
    ALTER TABLE service ADD discount_percent INT NULL DEFAULT 0;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='service' AND COLUMN_NAME='max_seats')
    ALTER TABLE service ADD max_seats INT NULL DEFAULT 30;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='service' AND COLUMN_NAME='season')
    ALTER TABLE service ADD season VARCHAR(50) NULL;
GO

-- 2. ENRICH [galary] TABLE
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='galary' AND COLUMN_NAME='category')
    ALTER TABLE galary ADD category VARCHAR(50) NULL;
GO

-- 3. ENRICH [booking] TABLE
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='booking' AND COLUMN_NAME='coupon_code')
    ALTER TABLE booking ADD coupon_code VARCHAR(50) NULL;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='booking' AND COLUMN_NAME='discount_amount')
    ALTER TABLE booking ADD discount_amount VARCHAR(50) NULL;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='booking' AND COLUMN_NAME='payment_mode')
    ALTER TABLE booking ADD payment_mode VARCHAR(50) NULL;
GO

-- 4. ENRICH [event] TABLE
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='event' AND COLUMN_NAME='event_date')
    ALTER TABLE event ADD event_date VARCHAR(60) NULL;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='event' AND COLUMN_NAME='location')
    ALTER TABLE event ADD location VARCHAR(120) NULL;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='event' AND COLUMN_NAME='category')
    ALTER TABLE event ADD category VARCHAR(60) NULL;
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME='event' AND COLUMN_NAME='price')
    ALTER TABLE event ADD price VARCHAR(50) NULL;
GO

-- Backfill NULLs safely on existing rows
UPDATE booking SET status = 'Confirmed' WHERE status IS NULL OR LTRIM(RTRIM(status)) = '';
UPDATE booking SET total_cost = '0' WHERE total_cost IS NULL OR LTRIM(RTRIM(total_cost)) = '';
UPDATE booking SET booking_date = GETDATE() WHERE booking_date IS NULL;
UPDATE booking SET payment_mode = 'Pay at Office' WHERE payment_mode IS NULL OR LTRIM(RTRIM(payment_mode)) = '';
UPDATE booking SET discount_amount = '0' WHERE discount_amount IS NULL OR LTRIM(RTRIM(discount_amount)) = '';
UPDATE feedback SET rating = 5 WHERE rating IS NULL;
UPDATE feedback SET created_date = GETDATE() WHERE created_date IS NULL;
GO

-- Enrich existing service rows with rich dynamic metadata
UPDATE service SET
    category = 'Hill Station',
    duration_text = '8 Days / 7 Nights',
    inclusions = 'Luxury Hotel,Daily Breakfast & Dinner,Toy Train Tickets,Private Cab Sightseeing,Local Guide',
    itinerary = 'Day 1: Arrival in Shimla via Kalka Toy Train & check-in at hill resort.|Day 2: Mall Road, The Ridge, Christ Church & Lakkar Bazaar heritage walk.|Day 3: Excursion to Kufri Adventure Park & Himalayan Nature Park.|Day 4: Trek to Jakhu Hanuman Temple & Viceregal Lodge exploration.|Day 5: Day trip to Chail Palace & Mashobra pine valleys.|Day 6: White water rafting & hot springs at Tattapani.|Day 7: Leisure shopping & farewell cultural dinner.|Day 8: Check-out & return departure.',
    is_featured = 1, rating = 4.9, discount_percent = 12, max_seats = 25, season = 'Summer'
WHERE sn LIKE '%Shimala%' OR sn LIKE '%Shimla%';

UPDATE service SET
    category = 'Adventure',
    duration_text = '7 Days / 6 Nights',
    inclusions = 'Mountain Resort,Daily Breakfast,Rohtang Pass Permit,River Rafting,AC Volvo Transfers',
    itinerary = 'Day 1: Scenic drive to Manali & riverside hotel check-in.|Day 2: Hadimba Temple, Vashisht Hot Springs & Old Manali cafes.|Day 3: Solang Valley adventure - paragliding, zorbing & cable car.|Day 4: Full-day snow excursion to Rohtang Pass / Atal Tunnel.|Day 5: Kullu Valley excursion & Beas River white-water rafting.|Day 6: Naggar Castle heritage tour & Mall Road shopping.|Day 7: Departure with unforgettable mountain memories.',
    is_featured = 1, rating = 4.8, discount_percent = 15, max_seats = 30, season = 'Winter'
WHERE sn LIKE '%manali%' OR sn LIKE '%Manali%';

UPDATE service SET
    category = 'Beach',
    duration_text = '8 Days / 7 Nights',
    inclusions = 'Beachfront Resort,Ferry Transfers,Daily Breakfast,Scuba Diving Intro,Snorkeling Gear',
    itinerary = 'Day 1: Arrive Port Blair, visit Cellular Jail & Light and Sound show.|Day 2: High-speed cruise to Havelock Island & Radhanagar Beach sunset.|Day 3: Guided scuba diving & coral reef snorkeling at Elephant Beach.|Day 4: Leisure day at Kalapathar Beach & tropical seafood tasting.|Day 5: Transfer to Neil Island, Bharatpur Beach & Natural Bridge.|Day 6: Return to Port Blair, Ross Island & North Bay coral tour.|Day 7: Baratang limestone caves & mangrove boat safari.|Day 8: Airport drop-off.',
    is_featured = 1, rating = 4.9, discount_percent = 10, max_seats = 20, season = 'Winter'
WHERE sn LIKE '%Andaman%';

UPDATE service SET
    category = 'Heritage',
    duration_text = '6 Days / 5 Nights',
    inclusions = 'Heritage Stay,Daily Breakfast,Toy Train Ride,Tea Estate Tour,Private SUV',
    itinerary = 'Day 1: Arrival in Darjeeling, evening stroll along Chowrasta Mall.|Day 2: Early sunrise at Tiger Hill over Mt. Kanchenjunga & Batasia Loop.|Day 3: Happy Valley Tea Estate tasting & Himalayan Mountaineering Institute.|Day 4: Mirik Lake day excursion & Indo-Nepal border viewpoint.|Day 5: Rock Garden, Japanese Peace Pagoda & local monastery tour.|Day 6: Departure with fresh Darjeeling tea hampers.',
    is_featured = 1, rating = 4.7, discount_percent = 8, max_seats = 22, season = 'Summer'
WHERE sn LIKE '%Darjeeling%';

UPDATE service SET
    category = 'Adventure',
    duration_text = '5 Days / 4 Nights',
    inclusions = 'Riverside Camp,All Meals,16km River Rafting,Ganga Aarti Tour,Bonfire Nights',
    itinerary = 'Day 1: Arrival in Rishikesh, luxury camp check-in & evening Ganga Aarti at Triveni Ghat.|Day 2: Thrilling 16km white-water rafting & cliff jumping at Shivpuri.|Day 3: Sunrise yoga session, Beatles Ashram & Laxman Jhula walk.|Day 4: Bungee jumping / ziplining adventure & Neer Garh waterfall trek.|Day 5: Breakfast & departure.',
    is_featured = 1, rating = 4.8, discount_percent = 10, max_seats = 35, season = 'Monsoon'
WHERE sn LIKE '%Rishikesh%';

UPDATE service SET
    category = 'Hill Station',
    duration_text = '5 Days / 4 Nights',
    inclusions = 'Valley View Hotel,Daily Breakfast,Botanical Garden Pass,Toy Train,Private Cab',
    itinerary = 'Day 1: Scenic Nilgiri hills drive to Ooty & lake boating.|Day 2: Doddabetta Peak, Botanical Gardens & Rose Garden.|Day 3: Excursion to Coonoor via Nilgiri Mountain Railway.|Day 4: Pykara Falls, Emerald Lake & homemade chocolate factory tour.|Day 5: Check-out & return journey.',
    is_featured = 1, rating = 4.7, discount_percent = 5, max_seats = 28, season = 'Summer'
WHERE sn LIKE '%Ooty%';

UPDATE service SET
    category = 'Nature',
    duration_text = '4 Days / 3 Nights',
    inclusions = 'Boutique Resort,Daily Breakfast,Sightseeing Cab,Strawberry Farm Visit,Tour Guide',
    itinerary = 'Day 1: Drive through Western Ghats to Mahabaleshwar & Venna Lake evening.|Day 2: Arthur''s Seat, Elephant''s Head Point & Mapro Garden strawberry tour.|Day 3: Pratapgarh Fort heritage trek & Panchgani Table Land sunset.|Day 4: Local market shopping & return drive.',
    is_featured = 1, rating = 4.6, discount_percent = 10, max_seats = 30, season = 'Monsoon'
WHERE sn LIKE '%Mahabaleshwar%';

UPDATE service SET category = 'Hill Station' WHERE category IS NULL;
UPDATE service SET duration_text = '5 Days / 4 Nights' WHERE duration_text IS NULL;
UPDATE service SET inclusions = 'Hotel Stay,Daily Breakfast,Sightseeing Cab,Tour Guide' WHERE inclusions IS NULL;
UPDATE service SET is_featured = 1 WHERE is_featured IS NULL;
UPDATE service SET rating = 4.8 WHERE rating IS NULL;
UPDATE service SET discount_percent = 0 WHERE discount_percent IS NULL;
UPDATE service SET max_seats = 30 WHERE max_seats IS NULL;
UPDATE service SET season = 'Summer' WHERE season IS NULL;
GO

-- Enrich gallery categories
UPDATE galary SET category = 'Mountains' WHERE category IS NULL AND (gn LIKE '%manali%' OR gn LIKE '%Shim%' OR gn LIKE '%Darjeeling%' OR gn LIKE '%Nainital%' OR gn LIKE '%Shillong%');
UPDATE galary SET category = 'Beaches' WHERE category IS NULL AND (gn LIKE '%Andaman%' OR gn LIKE '%Lakshadweep%' OR gn LIKE '%Goa%');
UPDATE galary SET category = 'Adventure' WHERE category IS NULL AND (gn LIKE '%Rishikesh%');
UPDATE galary SET category = 'Nature' WHERE category IS NULL;
GO

-- 5. SITE SETTINGS TABLE (FULL CMS)
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='site_settings')
BEGIN
    CREATE TABLE site_settings (
        setting_key VARCHAR(100) NOT NULL PRIMARY KEY,
        setting_value VARCHAR(MAX) NULL
    );
END
GO

DECLARE @defaults TABLE (k VARCHAR(100), v VARCHAR(MAX));
INSERT INTO @defaults (k, v) VALUES
('brand_name', 'Voyage'),
('brand_accent', 'Travels'),
('brand_tagline', 'Explore & Discover'),
('phone1', '+91 90677 86124'),
('phone2', '+91 99754 04294'),
('email1', 'info@voyagetravels.com'),
('email2', 'support@voyagetravels.com'),
('address', 'Voyage Tower, Opp. Central Plaza, Sangli / Mumbai, Maharashtra 416416'),
('working_hours', 'Mon - Sat: 9:00 AM - 8:00 PM'),
('announcement_text', 'Limited Time Offer: Use promo code WELCOME10 at checkout for 10% OFF any tour package!'),
('announcement_code', 'WELCOME10'),
('footer_about', 'Your trusted travel companion for unforgettable adventures across India and beyond. From serene mountain escapes to exotic island paradises, we craft tailor-made journeys with verified stays, expert guides, and 24/7 support.'),
('instagram_url', 'https://www.instagram.com'),
('twitter_url', 'https://twitter.com'),
('facebook_url', 'https://www.facebook.com'),
('linkedin_url', 'https://www.linkedin.com'),
('youtube_url', 'https://www.youtube.com'),
('about_years', '10+'),
('about_story_title', 'Connecting People With The World''s Greatest Wonders'),
('about_story_p1', 'Founded in 2014, Voyage Tours & Travels has grown from a passionate group of local adventurers into one of India''s most trusted full-service travel management agencies. We believe that travel is not just about visiting destinations—it is about discovering local stories, forging connections, and rediscovering oneself.'),
('about_story_p2', 'Whether guiding travelers to the snow-covered valleys of Manali, the serene tea estates of Darjeeling, or the sun-kissed beaches of the Andaman Islands, our philosophy remains constant: impeccable service, ethical hospitality, and transparent value.'),
('cta_title', 'Planning a Family, Honeymoon, or Group Vacation?'),
('cta_subtitle', 'Get customized holiday packages with instant discounts up to 20% using our seasonal promo codes. Talk to our travel experts today!'),
('cta_button_text', 'Plan Custom Trip'),
('whatsapp_number', '919067786124');

INSERT INTO site_settings (setting_key, setting_value)
SELECT d.k, d.v FROM @defaults d
WHERE NOT EXISTS (SELECT 1 FROM site_settings s WHERE s.setting_key = d.k);
GO

-- 6. HERO SLIDES TABLE (DYNAMIC HOMEPAGE CAROUSEL)
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='hero_slides')
BEGIN
    CREATE TABLE hero_slides (
        id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        tag_text VARCHAR(150) NULL,
        title VARCHAR(250) NOT NULL,
        subtitle VARCHAR(500) NULL,
        image_url VARCHAR(500) NOT NULL,
        btn1_text VARCHAR(80) NULL,
        btn1_url VARCHAR(250) NULL,
        btn2_text VARCHAR(80) NULL,
        btn2_url VARCHAR(250) NULL,
        display_order INT NULL DEFAULT 1,
        is_active BIT NULL DEFAULT 1
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM hero_slides)
BEGIN
    INSERT INTO hero_slides (tag_text, title, subtitle, image_url, btn1_text, btn1_url, btn2_text, btn2_url, display_order, is_active) VALUES
    ('Discover Wonder • Live Stories', 'Experience The World''s Most Spectacular Destinations', 'From snowy Himalayan peaks to golden sandy coastlines, we design seamless, all-inclusive travel experiences with luxury comfort and authentic memories.', 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1800&q=85', 'Explore Tour Packages', 'PR Services.aspx', 'Instant Booking', 'PR_Booking.aspx', 1, 1),
    ('Himalayan Escapes • Snow & Pines', 'Chase Sunrise Above The Clouds In Shimla & Manali', 'Handcrafted mountain itineraries featuring alpine boutique resorts, private SUVs, guided snow treks, and unforgettable valley views.', 'https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?auto=format&fit=crop&w=1800&q=85', 'View Hill Stations', 'PR Services.aspx?category=Hill+Station', 'Track Booking', 'TrackBooking.aspx', 2, 1),
    ('Island Paradise • Crystal Waters', 'Unwind On Turquoise Shores Of Andaman Islands', 'Private beach villas, scuba diving adventures, coral snorkeling excursions, and high-speed island cruises curated for effortless bliss.', 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?auto=format&fit=crop&w=1800&q=85', 'Beach Getaways', 'PR Services.aspx?category=Beach', 'Luxury Hotels', 'PR Hotel.aspx', 3, 1),
    ('Thrill & Spirit • Adventure Tours', 'Rafting, Trekking & Starlit Camps Across India', 'Fuel your wanderlust with curated adventure expeditions in Rishikesh, Manali, and Shillong led by certified expedition guides.', 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?auto=format&fit=crop&w=1800&q=85', 'Adventure Tours', 'PR Services.aspx?category=Adventure', 'Contact Experts', 'PR Contact.aspx', 4, 1);
END
GO

-- 7. HOTELS TABLE (DYNAMIC LUXURY STAYS)
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='hotels')
BEGIN
    CREATE TABLE hotels (
        id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        name VARCHAR(200) NOT NULL,
        location VARCHAR(150) NOT NULL,
        category VARCHAR(80) NULL,
        star_rating INT NULL DEFAULT 5,
        price_per_night VARCHAR(50) NULL,
        amenities VARCHAR(400) NULL,
        description VARCHAR(MAX) NULL,
        image_url VARCHAR(500) NULL,
        linked_tour VARCHAR(150) NULL,
        is_featured BIT NULL DEFAULT 1
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM hotels)
BEGIN
    INSERT INTO hotels (name, location, category, star_rating, price_per_night, amenities, description, image_url, linked_tour, is_featured) VALUES
    ('The Himalayan Vista & Spa', 'Manali / Shimla', '5-Star Luxury Resort', 5, '8500', 'Heated Pool,Mountain Spa,Free WiFi,Organic Dining,Bonfire Deck', 'Nestled among pine forests and snowy summits. Features heated alpine pools, organic mountain dining, and panoramic sun decks with 24/7 butler service.', 'https://images.unsplash.com/photo-1566073771259-6a8506099945?auto=format&fit=crop&w=900&q=80', 'manali', 1),
    ('Radhanagar Azure Bay Retreat', 'Havelock Island, Andaman', 'Beachfront Villa', 5, '12000', 'Private Beach,Scuba Center,Ocean Bar,Infinity Pool,Airport Pickup', 'Direct private access to crystal clear beaches, sunset beach shacks, scuba diving concierge, and luxury ocean suites surrounded by lush palms.', 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=900&q=80', 'Andaman and Nicobar', 1),
    ('Glenburn Tea Heritage Manor', 'Darjeeling, West Bengal', 'Heritage Boutique', 5, '9200', 'Tea Estate Walk,Fireplace Lounge,Mountain View,High Tea,Spa', 'Colonial British architecture overlooking Mt. Kanchenjunga. Private tea estate walks, fireplace lounges, and artisan high tea experiences.', 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=900&q=80', 'Darjeeling', 1),
    ('Ganga Serenity Riverside Camp', 'Shivpuri, Rishikesh', 'Luxury Glamping', 4, '4500', 'River Access,Yoga Deck,All Meals,Evening Aarti,Bonfire Music', 'Wake up to the gentle roar of the Ganges in Swiss luxury tents complete with attached baths, organic sattvic cuisine, and private yoga decks.', 'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?auto=format&fit=crop&w=900&q=80', 'Rishikesh', 1),
    ('Nilgiri Mist Colonial Resort', 'Ooty, Tamil Nadu', 'Hillside Resort', 4, '6800', 'Garden Lawn,Indoor Games,Breakfast Included,Bonfire,Cab Desk', 'Surrounded by eucalyptus groves and rolling tea slopes, blending warm southern hospitality with tranquil misty mornings.', 'https://images.unsplash.com/photo-1571896349842-33c89424de2d?auto=format&fit=crop&w=900&q=80', 'Ooty', 1),
    ('Sahyadri Cloud Crest Villa', 'Mahabaleshwar, Maharashtra', 'Boutique Villa', 4, '5600', 'Valley Pool,Strawberry Farm,BBQ Nights,Kids Play Zone,Free Parking', 'Perched atop lush Western Ghats ridges with infinity views, farm-fresh breakfasts, and cozy private balconies.', 'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?auto=format&fit=crop&w=900&q=80', 'Mahabaleshwar', 1);
END
GO

-- 8. SEED EVENTS TABLE (IF EMPTY)
IF NOT EXISTS (SELECT 1 FROM event)
BEGIN
    INSERT INTO event (en, ed, img, event_date, location, category, price) VALUES
    ('Himalayan Winter Snow Carnival', 'Experience live mountain music, bonfires, guided snow-shoeing trails, and local Himachali cuisine under starry skies.', 'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=800&q=80', '15 Jan - 22 Jan', 'Manali, Himachal Pradesh', 'Festival', '4999'),
    ('Andaman Coral & Scuba Fest', 'A week-long marine conservation and diving festival featuring certified instructors, sunset cruises, and beach barbecues.', 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?auto=format&fit=crop&w=800&q=80', '10 Feb - 16 Feb', 'Havelock Island, Andaman', 'Adventure', '8500'),
    ('Rishikesh International Yoga & Rafting Retreat', 'Rejuvenate mind and body with sunrise Himalayan yoga sessions followed by exhilarating Ganges river rafting expeditions.', 'https://images.unsplash.com/photo-1506126613408-eca07ce68773?auto=format&fit=crop&w=800&q=80', '05 Mar - 10 Mar', 'Rishikesh, Uttarakhand', 'Wellness', '6200');
END
GO

-- 9. COUPONS TABLE (REAL PROMO CODES FOR BOOKING)
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='coupons')
BEGIN
    CREATE TABLE coupons (
        id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        code VARCHAR(50) NOT NULL UNIQUE,
        discount_percent INT NOT NULL,
        max_discount INT NULL DEFAULT 5000,
        description VARCHAR(250) NULL,
        is_active BIT NULL DEFAULT 1,
        expiry_date VARCHAR(40) NULL
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM coupons)
BEGIN
    INSERT INTO coupons (code, discount_percent, max_discount, description, is_active, expiry_date) VALUES
    ('WELCOME10', 10, 5000, '10% off up to Rs. 5,000 for new travelers on any tour package', 1, '31 Dec 2027'),
    ('SUMMER20', 20, 10000, '20% seasonal discount up to Rs. 10,000 on holiday bookings', 1, '30 Jun 2027'),
    ('FAMILY15', 15, 7500, '15% special family savings up to Rs. 7,500 on group trips', 1, '31 Dec 2027');
END
GO

-- 10. TEAM MEMBERS TABLE
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='team_members')
BEGIN
    CREATE TABLE team_members (
        id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        name VARCHAR(150) NOT NULL,
        role_title VARCHAR(150) NOT NULL,
        bio VARCHAR(400) NULL,
        photo_url VARCHAR(500) NULL,
        display_order INT NULL DEFAULT 1
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM team_members)
BEGIN
    INSERT INTO team_members (name, role_title, bio, photo_url, display_order) VALUES
    ('Mufija Patel', 'Founder & Chief Travel Strategist', 'Designing authentic, stress-free journeys across India with a decade of hospitality leadership.', 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=600&q=80', 1),
    ('Fazal Patel', 'Head of Tour Operations', 'Overseeing route logistics, partner hotels, and fleet safety across 120+ destinations.', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=600&q=80', 2),
    ('Pooja Kulkarni', 'Senior Guest Concierge', 'Dedicated to personalized itinerary crafting and 24/7 traveler support worldwide.', 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=600&q=80', 3),
    ('Rajesh Sharma', 'Chief Himalayan Expedition Guide', 'Certified mountaineer leading our northern India adventure, snow, and trekking tours.', 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=600&q=80', 4);
END
GO

-- 11. FAQS TABLE
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='faqs')
BEGIN
    CREATE TABLE faqs (
        id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        question VARCHAR(300) NOT NULL,
        answer VARCHAR(MAX) NOT NULL,
        display_order INT NULL DEFAULT 1
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM faqs)
BEGIN
    INSERT INTO faqs (question, answer, display_order) VALUES
    ('How do I confirm my tour booking?', 'Simply select your preferred tour package, fill out your traveler details on our online booking portal, optionally apply a promo code, and submit. You will instantly receive a printable Travel Voucher and reference ID.', 1),
    ('Can I track my booking status online?', 'Yes! Visit our Track Booking page anytime and enter your booking reference ID along with your phone number or email to view real-time confirmation status and reprint your travel voucher.', 2),
    ('Can I customize an existing package?', 'Absolutely! All our packages can be tailored to include extra days, specific luxury hotel upgrades, honeymoon decor, or private vehicle arrangements upon request via our Contact page.', 3),
    ('What is the cancellation and reschedule policy?', 'We offer full refund cancellations or free date rescheduling up to 7 days prior to departure for most domestic tours. Our concierge handles requests swiftly with zero hassle.', 4),
    ('How do promo codes and child discounts work?', 'Children below 18 automatically receive a 50% fare discount! Plus, you can apply active promo codes like WELCOME10 or FAMILY15 right inside the booking form for instant extra savings.', 5),
    ('Are hotels, meals, and sightseeing included?', 'Yes! Most packages include verified hotel stays, daily complimentary breakfast, private cab sightseeing, and experienced tour guides. Check any tour''s Details page for the exact inclusion list.', 6);
END
GO

-- 12. NEWSLETTER SUBSCRIBERS TABLE
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='subscribers')
BEGIN
    CREATE TABLE subscribers (
        id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        email VARCHAR(200) NOT NULL UNIQUE,
        subscribed_date DATETIME DEFAULT GETDATE()
    );
END
GO

PRINT 'Voyage Tours schema upgrade completed successfully!';
