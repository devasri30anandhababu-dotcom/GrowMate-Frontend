-- ============================================================================
-- GrowMate - Reporting & Read-Only Analytics Views
-- Compatible with MySQL 8 and database/schema.sql (growmate_db)
-- ============================================================================

USE growmate_db;

-- 1. Public catalog summary with category metadata and verified guide counts
CREATE OR REPLACE VIEW vw_plant_catalog_summary AS
SELECT
    p.id AS plant_id,
    p.name AS plant_name,
    p.scientific_name,
    p.slug,
    c.name AS category_name,
    c.slug AS category_slug,
    p.difficulty,
    p.growing_season,
    p.featured,
    COUNT(DISTINCT CASE WHEN g.status = 'APPROVED' THEN g.id END) AS approved_guide_count,
    COUNT(DISTINCT s.id) AS growth_stage_count,
    COUNT(DISTINCT pb.book_id) AS recommended_book_count
FROM plants p
INNER JOIN plant_categories c ON c.id = p.category_id
LEFT JOIN growing_guides g ON g.plant_id = p.id
LEFT JOIN plant_growth_stages s ON s.plant_id = p.id
LEFT JOIN plant_books pb ON pb.plant_id = p.id
GROUP BY
    p.id, p.name, p.scientific_name, p.slug,
    c.name, c.slug, p.difficulty, p.growing_season, p.featured;

-- 2. Approved nursery inventory ready for public search and filtering
CREATE OR REPLACE VIEW vw_approved_nursery_inventory AS
SELECT
    n.id AS nursery_id,
    n.nursery_name,
    n.district,
    n.town,
    n.pincode,
    n.opening_hours,
    n.is_demo_data,
    np.id AS inventory_id,
    np.plant_id,
    np.plant_name,
    np.price,
    np.stock_quantity,
    np.available,
    np.notes
FROM nursery_profiles n
INNER JOIN nursery_plants np ON np.nursery_id = n.id
WHERE n.status = 'APPROVED'
  AND np.available = TRUE
  AND np.stock_quantity > 0;

-- 3. Aggregated ratings for visible plant reviews
CREATE OR REPLACE VIEW vw_plant_review_stats AS
SELECT
    p.id AS plant_id,
    p.name AS plant_name,
    COUNT(r.id) AS review_count,
    ROUND(AVG(r.rating), 2) AS avg_rating
FROM plants p
LEFT JOIN plant_reviews r
    ON r.plant_id = p.id
   AND r.hidden = FALSE
GROUP BY p.id, p.name;

-- 4. Aggregated ratings for visible nursery reviews
CREATE OR REPLACE VIEW vw_nursery_review_stats AS
SELECT
    n.id AS nursery_id,
    n.nursery_name,
    n.district,
    n.town,
    COUNT(r.id) AS review_count,
    ROUND(AVG(r.rating), 2) AS avg_rating
FROM nursery_profiles n
LEFT JOIN nursery_reviews r
    ON r.nursery_id = n.id
   AND r.hidden = FALSE
WHERE n.status = 'APPROVED'
GROUP BY n.id, n.nursery_name, n.district, n.town;

-- 5. Unified pending admin moderation queue counts
CREATE OR REPLACE VIEW vw_pending_moderation_queue AS
SELECT 'GROWING_GUIDE' AS item_type, COUNT(*) AS pending_count
FROM growing_guides WHERE status = 'PENDING'
UNION ALL
SELECT 'EXPERT_APPLICATION', COUNT(*)
FROM expert_applications WHERE status = 'PENDING'
UNION ALL
SELECT 'EXPERT_TIP', COUNT(*)
FROM expert_tips WHERE status = 'PENDING'
UNION ALL
SELECT 'NURSERY_PROFILE', COUNT(*)
FROM nursery_profiles WHERE status = 'PENDING'
UNION ALL
SELECT 'NURSERY_SUGGESTION', COUNT(*)
FROM nursery_suggestions WHERE status = 'PENDING'
UNION ALL
SELECT 'OPEN_REPORT', COUNT(*)
FROM reports WHERE status = 'OPEN';
