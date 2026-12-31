-- ============================================================================
-- GrowMate - Common Reference SQL Queries
-- Example queries for backend integration, debugging, and verification.
-- Replace placeholder values (e.g. 'BEGINNER', 'Coimbatore') as needed.
-- ============================================================================

USE growmate_db;

-- 1. Browse plants by category slug and difficulty
SELECT p.id, p.name, p.scientific_name, c.name AS category, p.difficulty, p.growing_season
FROM plants p
INNER JOIN plant_categories c ON c.id = p.category_id
WHERE c.slug = 'vegetables'
  AND p.difficulty = 'BEGINNER'
ORDER BY p.featured DESC, p.name ASC;

-- 2. Load a plant detail card with its ordered growth stages
SELECT s.stage_order, s.stage_name, s.duration_days, s.description, s.care_tip
FROM plant_growth_stages s
INNER JOIN plants p ON p.id = s.plant_id
WHERE p.slug = 'heirloom-roma-tomato'
ORDER BY s.stage_order ASC;

-- 3. Recommended books for a specific plant
SELECT b.title, b.author, b.category, b.published_year, pb.relevance_note, b.external_url
FROM plant_books pb
INNER JOIN books b ON b.id = pb.book_id
INNER JOIN plants p ON p.id = pb.plant_id
WHERE p.slug = 'monstera-deliciosa'
ORDER BY b.title ASC;

-- 4. Search approved nurseries by district and optional plant name keyword
SELECT n.id, n.nursery_name, n.district, n.town, n.pincode, n.opening_hours,
       np.plant_name, np.price, np.stock_quantity
FROM nursery_profiles n
INNER JOIN nursery_plants np ON np.nursery_id = n.id
WHERE n.status = 'APPROVED'
  AND np.available = TRUE
  AND n.district = 'Coimbatore'
  AND np.plant_name LIKE '%Monstera%'
ORDER BY np.price ASC;

-- 5. Upcoming incomplete care reminders due today or overdue for a user
SELECT r.id, r.title, r.reminder_type, r.next_due_date, r.frequency_days,
       ug.nickname AS garden_plant
FROM care_reminders r
LEFT JOIN user_garden ug ON ug.id = r.garden_id
WHERE r.user_id = 1
  AND r.completed = FALSE
  AND r.next_due_date <= CURRENT_DATE
ORDER BY r.next_due_date ASC;

-- 6. Latest visible community feed posts with like and comment counts
SELECT cp.id, cp.title, cp.post_type, u.full_name AS author_name, cp.created_at,
       COUNT(DISTINCT pl.user_id) AS like_count,
       COUNT(DISTINCT CASE WHEN pc.hidden = FALSE THEN pc.id END) AS comment_count
FROM community_posts cp
INNER JOIN users u ON u.id = cp.author_id
LEFT JOIN post_likes pl ON pl.post_id = cp.id
LEFT JOIN post_comments pc ON pc.post_id = cp.id
WHERE cp.hidden = FALSE
GROUP BY cp.id, cp.title, cp.post_type, u.full_name, cp.created_at
ORDER BY cp.created_at DESC
LIMIT 20;

-- 7. Check database row counts after loading schema and seed data
SELECT 'platform_settings' AS table_name, COUNT(*) AS row_count FROM platform_settings
UNION ALL SELECT 'plant_categories', COUNT(*) FROM plant_categories
UNION ALL SELECT 'plants', COUNT(*) FROM plants
UNION ALL SELECT 'growing_guides', COUNT(*) FROM growing_guides
UNION ALL SELECT 'plant_growth_stages', COUNT(*) FROM plant_growth_stages
UNION ALL SELECT 'books', COUNT(*) FROM books
UNION ALL SELECT 'plant_books', COUNT(*) FROM plant_books
UNION ALL SELECT 'nursery_profiles', COUNT(*) FROM nursery_profiles
UNION ALL SELECT 'nursery_plants', COUNT(*) FROM nursery_plants;
