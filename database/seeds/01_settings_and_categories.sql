-- ============================================================================
-- GrowMate - Demonstration Sample Data
-- IMPORTANT: All sample nurseries, reviews, and community entries are clearly
-- marked as demonstration data (is_demo_data = TRUE) and do not represent real
-- verified businesses or customer accounts.
--
-- Admin account initialization is handled securely by AdminInitializer.java
-- using environment variables (GROWMATE_ADMIN_EMAIL / GROWMATE_ADMIN_PASSWORD).
-- No production password is stored in SQL or source code.
-- ============================================================================

USE growmate_db;

-- PLATFORM SETTINGS
INSERT INTO platform_settings (setting_key, setting_value, description) VALUES
('platform.name', 'GrowMate', 'Public platform title'),
('platform.tagline', 'Your journey to a greener life starts here.', 'Hero tagline'),
('uploads.max_size_mb', '5', 'Maximum image upload size in MB'),
('moderation.require_guide_approval', 'true', 'Require admin approval before publishing expert guides'),
('moderation.require_nursery_approval', 'true', 'Require admin approval before public nursery listing'),
('reminders.scheduler_enabled', 'true', 'Enable daily scheduled care reminder notifications');

-- 8 PLANT CATEGORIES
INSERT INTO plant_categories (id, name, slug, description, icon_name, display_order) VALUES
(1, 'Vegetables',        'vegetables',        'Nutrient-rich kitchen crops suited for raised beds, balconies, and sunlit plots.', 'carrot',    1),
(2, 'Fruits',            'fruits',            'Dwarf trees, berries, and climbing vines for home harvests across seasons.',       'cherry',    2),
(3, 'Flowers',           'flowers',           'Pollinator-friendly blooms and fragrant perennials for borders and containers.',    'flower',    3),
(4, 'Indoor Plants',     'indoor-plants',     'Architectural foliage plants curated for bright rooms and gentle indirect light.', 'leaf',      4),
(5, 'Outdoor Plants',    'outdoor-plants',    'Hardy shrubs, shade climbers, and terrace specimens built for open skies.',        'trees',     5),
(6, 'Medicinal Plants',  'medicinal-plants',  'Traditional home-garden botanicals valued for soothing teas and natural care.',    'heart-pulse', 6),
(7, 'Herbs',             'herbs',             'Culinary aromatics for windowsills, clay pots, and fragrant stepping borders.',    'sprout',    7),
(8, 'Ornamental Plants', 'ornamental-plants', 'Sculptural textures, variegated leaves, and calming focal plants for patios.',     'sun',       8);
