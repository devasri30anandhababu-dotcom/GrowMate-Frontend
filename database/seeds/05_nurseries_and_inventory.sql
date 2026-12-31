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

-- DEMO NURSERIES (explicitly labeled as Demonstration Data)
INSERT INTO nursery_profiles
(id, owner_id, owner_name, nursery_name, email, phone, address, district, town, pincode, description, opening_hours, status, is_demo_data)
VALUES
(1, NULL, 'Ananya Subramanian (Demo)', 'Fernwood Botanical Nursery [Demo Listing]', 'demo-fernwood@example.invalid', '+91 98000 10001',
 '14 Banyan Grove Road, Near Botanical Tank', 'Coimbatore', 'RS Puram', '641002',
 'Demonstration nursery listing specializing in indoor aroids, glazed terracotta planters, and organic vermicompost blends.',
 'Mon–Sat, 8:30 AM – 6:30 PM', 'APPROVED', TRUE),

(2, NULL, 'Karthik Natarajan (Demo)', 'Meadowline Heirloom Greens [Demo Listing]', 'demo-meadowline@example.invalid', '+91 98000 10002',
 '82 River View Lane, Orchard Cross', 'Chennai', 'Adyar', '600020',
 'Demonstration nursery listing showcasing heirloom vegetable saplings, culinary herbs, and balcony raised-bed kits.',
 'Tue–Sun, 7:30 AM – 6:00 PM', 'APPROVED', TRUE),

(3, NULL, 'Meera Deshmukh (Demo)', 'Terracotta & Thyme Nursery [Demo Listing]', 'demo-terracotta@example.invalid', '+91 98000 10003',
 '29 Hillside Courtyard, Old Market Road', 'Bengaluru', 'Indiranagar', '560038',
 'Demonstration nursery listing offering Mediterranean herbs, citrus saplings, and breathable handmade clay pots.',
 'Mon–Sun, 9:00 AM – 7:00 PM', 'APPROVED', TRUE),

(4, NULL, 'Rohan Kulkarni (Demo)', 'Verdant Courtyard Plants [Demo Listing]', 'demo-verdant@example.invalid', '+91 98000 10004',
 '5 Lake Breeze Avenue, West Extension', 'Pune', 'Kothrud', '411038',
 'Demonstration nursery listing focused on architectural ornamental trees, courtyard ferns, and natural soil amendments.',
 'Mon–Sat, 8:00 AM – 6:00 PM', 'APPROVED', TRUE);

-- DEMO NURSERY INVENTORY
INSERT INTO nursery_plants (nursery_id, plant_id, plant_name, price, stock_quantity, available, notes) VALUES
(1, 10, 'Monstera Deliciosa (8-inch pot)', 650.00, 18, TRUE, 'Healthy fenestrated starter plants in chunky bark mix.'),
(1, 11, 'Fiddle Leaf Fig (2.5 ft)',        980.00, 7,  TRUE, 'Acclimated indoors with balanced canopy.'),
(1, 12, 'Golden Pothos Hanging Basket',    320.00, 24, TRUE, 'Full trailing vines ready for shelves.'),
(1, 22, 'Snake Plant Laurentii',           280.00, 0,  FALSE,'Currently restocking next week.'),

(2, 1,  'Heirloom Roma Tomato Saplings',    85.00, 45, TRUE, 'Hardened seedlings ready for deep pots.'),
(2, 2,  'Baby Spinach Seed Pack',           60.00, 60, TRUE, 'Non-GMO demonstration pack (~120 seeds).'),
(2, 16, 'Holy Basil (Tulsi) Sapling',       95.00, 32, TRUE, 'Organically grown in clay cups.'),
(2, 19, 'Sweet Genovese Basil',            110.00, 28, TRUE, 'Fragrant kitchen-ready plants.'),

(3, 7,  'English Lavender (Terracotta)',   420.00, 14, TRUE, 'Potted in gritty sandy blend.'),
(3, 4,  'Dwarf Meyer Lemon (Grafted)',     890.00, 9,  TRUE, 'Healthy 2-year grafted patio tree.'),
(3, 20, 'Garden Rosemary',                 210.00, 19, TRUE, 'Compact aromatic culinary herb.'),
(3, 21, 'Spearmint',                       120.00, 30, TRUE, 'Vigorous rooted cuttings.'),

(4, 13, 'Container Olive Tree (Demo)',    1450.00, 6,  TRUE, 'Sculptural courtyard focal tree.'),
(4, 15, 'Boston Fern',                     340.00, 16, TRUE, 'Lush veranda specimen.'),
(4, 24, 'Jade Plant (Ceramic Bowl)',       390.00, 22, TRUE, 'Compact desk-sized succulent.'),
(4, 9,  'Arabian Jasmine (Mogra)',         240.00, 0,  FALSE,'Next flowering batch arriving soon.');
