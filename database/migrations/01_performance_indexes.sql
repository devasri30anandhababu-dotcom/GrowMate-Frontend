-- ============================================================================
-- GrowMate - Composite Performance Indexes Migration
-- Adds multi-column covering indexes aligned with common catalog, nursery,
-- community feed, review aggregation, and audit lookup queries.
-- Compatible with MySQL 8 and database/schema.sql (growmate_db).
-- ============================================================================

USE growmate_db;

-- Catalog filtering by category, difficulty, and featured sort order
CREATE INDEX idx_plants_cat_diff_featured
    ON plants (category_id, difficulty, featured);

-- Public nursery discovery filtered by approval status and district/town
CREATE INDEX idx_nursery_status_district
    ON nursery_profiles (status, district, town);

-- Cross-nursery plant stock and price comparison for a catalog plant
CREATE INDEX idx_nursery_plants_plant_avail
    ON nursery_plants (plant_id, available, price);

-- Personal garden filtering by owner and plant health status
CREATE INDEX idx_user_garden_user_health
    ON user_garden (user_id, health_status);

-- Community feed pagination for visible posts (newest first)
CREATE INDEX idx_posts_hidden_created
    ON community_posts (hidden, created_at);

-- Community feed filtered by post type and visibility
CREATE INDEX idx_posts_type_hidden_created
    ON community_posts (post_type, hidden, created_at);

-- Covering indexes for average rating and review count aggregations
CREATE INDEX idx_plant_reviews_plant_rating
    ON plant_reviews (plant_id, hidden, rating);

CREATE INDEX idx_nursery_reviews_nursery_rating
    ON nursery_reviews (nursery_id, hidden, rating);

-- Entity-scoped audit log history lookups (newest first)
CREATE INDEX idx_audit_entity
    ON audit_logs (entity_type, entity_id, created_at);
