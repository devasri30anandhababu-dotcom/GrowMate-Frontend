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

-- 12 GARDENING BOOKS (real classic/reference books with Open Library links)
INSERT INTO books (id, title, author, category, isbn, published_year, pages, description, cover_tone, external_url, link_label, is_demo_data) VALUES
(1,  'The Vegetable Gardener’s Bible',       'Edward C. Smith',      'Vegetables',      '9781603424752', 2009, 352, 'A foundational guide to deep raised beds, healthy soil life, and intensive kitchen-garden harvests.', '#315B43', 'https://openlibrary.org/search?q=The+Vegetable+Gardeners+Bible+Edward+Smith', 'Open Library', FALSE),
(2,  'The New Plant Parent',                 'Darryl Cheng',         'Indoor Plants',   '9781419732393', 2019, 256, 'A calm, observation-first handbook explaining indoor light measurement, watering rhythm, and steady growth.', '#243F32', 'https://openlibrary.org/search?q=The+New+Plant+Parent+Darryl+Cheng', 'Open Library', FALSE),
(3,  'All New Square Foot Gardening',        'Mel Bartholomew',      'Vegetables',      '9780760362853', 2018, 272, 'Practical grid-based layout techniques that maximize harvests inside compact urban courtyards and patios.', '#858C65', 'https://openlibrary.org/search?q=Square+Foot+Gardening+Mel+Bartholomew', 'Open Library', FALSE),
(4,  'Teaming with Microbes',                'Jeff Lowenfels',       'Soil Science',    '9781604691139', 2010, 220, 'An accessible dive into the living soil food web that powers resilient organic plants without synthetic feeds.', '#5E4B3C', 'https://openlibrary.org/search?q=Teaming+with+Microbes+Jeff+Lowenfels', 'Open Library', FALSE),
(5,  'The Herbal Apothecary',                'JJ Pursell',           'Medicinal & Herbs','9781604695670', 2015, 296, 'Practical botanical profiles covering cultivation, drying, and gentle home preparations for medicinal herbs.', '#4B6452', 'https://openlibrary.org/search?q=The+Herbal+Apothecary+JJ+Pursell', 'Open Library', FALSE),
(6,  'RHS Encyclopedia of Plants & Flowers', 'Christopher Brickell', 'Reference',       '9781465480637', 2019, 744, 'A comprehensive visual directory of ornamental, flowering, and woody garden species organized by color and season.', '#2C4A3B', 'https://openlibrary.org/search?q=RHS+Encyclopedia+of+Plants+and+Flowers', 'Open Library', FALSE),
(7,  'Gaia’s Garden',                        'Toby Hemenway',        'Outdoor & Design','9781603580298', 2009, 328, 'Thoughtful ecological home-garden design using layered perennials, rainwater harvesting, and companion guilds.', '#6F7A57', 'https://openlibrary.org/search?q=Gaias+Garden+Toby+Hemenway', 'Open Library', FALSE),
(8,  'Rodale’s Basic Organic Gardening',     'Deborah L. Martin',    'Organic Care',    '9781623363864', 2015, 368, 'Clear step-by-step advice for composting, natural pest balance, seed saving, and thriving year-round beds.', '#3A5A40', 'https://openlibrary.org/search?q=Rodales+Basic+Organic+Gardening', 'Open Library', FALSE),
(9,  'The Fruit Gardener’s Bible',           'Lewis Hill',           'Fruits',          '9781603425674', 2011, 320, 'Essential pruning, grafting, and seasonal care guidance for home fruit trees, citrus, berries, and vines.', '#9C5B42', 'https://openlibrary.org/search?q=The+Fruit+Gardeners+Bible+Lewis+Hill', 'Open Library', FALSE),
(10, 'The Well-Tended Perennial Garden',     'Tracy DiSabato-Aust',  'Flowers',         '9781604697070', 2017, 384, 'Detailed pruning, deadheading, and seasonal maintenance techniques to keep flowering borders structured and lush.', '#6E5D75', 'https://openlibrary.org/search?q=Well-Tended+Perennial+Garden', 'Open Library', FALSE),
(11, 'Herbs for the Home',                   'Jekka McVicar',        'Herbs',           '9781405332873', 2009, 256, 'Intimate cultivation notes for culinary classics including basil, lavender, rosemary, mint, and thyme.', '#5B7059', 'https://openlibrary.org/search?q=Jekka+McVicar+Herbs', 'Open Library', FALSE),
(12, 'Planting in a Post-Wild World',        'Thomas Rainer',        'Ornamental',      '9781604695533', 2015, 272, 'Modern natural landscape composition showing how structural trees and textured grasses create calm living spaces.', '#384D42', 'https://openlibrary.org/search?q=Planting+in+a+Post-Wild+World', 'Open Library', FALSE);

-- PLANT <-> BOOK RECOMMENDATIONS
INSERT INTO plant_books (plant_id, book_id, relevance_note) VALUES
(1, 1, 'Deep soil bed tips for heavy heirloom tomato harvests.'),
(1, 8, 'Organic calcium and blight prevention strategies.'),
(2, 3, 'Compact succession sowing grids for leafy greens.'),
(4, 9, 'Seasonal citrus pruning and organic fruit-tree feeding.'),
(7, 11,'Drought-tolerant Mediterranean herb care in clay pots.'),
(10, 2,'Light exposure and repotting rhythm for indoor aroids.'),
(11, 2,'Practical troubleshooting for indoor Fiddle Leaf Figs.'),
(12, 2,'Easy propagation and trailing indoor plant placement.'),
(16, 5,'Cultivating and air-drying home medicinal herbs.'),
(19, 11,'Pruning above leaf nodes for bushy kitchen basil.'),
(20, 11,'Terracotta drainage for woody culinary rosemary.'),
(23, 12,'Structural pairing for ornamental courtyard trees.');
