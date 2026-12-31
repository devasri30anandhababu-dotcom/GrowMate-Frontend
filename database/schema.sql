-- ============================================================================
-- GrowMate - Complete MySQL 8 Relational Database Schema
-- Database: growmate_db
-- Charset: utf8mb4 / Collation: utf8mb4_unicode_ci
-- ============================================================================

CREATE DATABASE IF NOT EXISTS growmate_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE growmate_db;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS reports;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS nursery_enquiries;
DROP TABLE IF EXISTS nursery_reviews;
DROP TABLE IF EXISTS plant_reviews;
DROP TABLE IF EXISTS post_comments;
DROP TABLE IF EXISTS post_likes;
DROP TABLE IF EXISTS community_posts;
DROP TABLE IF EXISTS care_reminders;
DROP TABLE IF EXISTS growth_updates;
DROP TABLE IF EXISTS user_garden;
DROP TABLE IF EXISTS favorite_books;
DROP TABLE IF EXISTS favorite_plants;
DROP TABLE IF EXISTS plant_books;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS plant_growth_stages;
DROP TABLE IF EXISTS growing_guides;
DROP TABLE IF EXISTS nursery_plants;
DROP TABLE IF EXISTS nursery_suggestions;
DROP TABLE IF EXISTS nursery_profiles;
DROP TABLE IF EXISTS expert_applications;
DROP TABLE IF EXISTS expert_tips;
DROP TABLE IF EXISTS plants;
DROP TABLE IF EXISTS plant_categories;
DROP TABLE IF EXISTS platform_settings;
DROP TABLE IF EXISTS users;

SET FOREIGN_KEY_CHECKS = 1;

-- 1. USERS
CREATE TABLE users (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    full_name       VARCHAR(120)    NOT NULL,
    email           VARCHAR(180)    NOT NULL,
    phone           VARCHAR(24)     NOT NULL,
    password_hash   VARCHAR(255)    NOT NULL,
    role            ENUM('USER', 'NURSERY_OWNER', 'GARDENING_EXPERT', 'ADMIN') NOT NULL DEFAULT 'USER',
    district        VARCHAR(100)    NOT NULL,
    town            VARCHAR(100)    NOT NULL,
    pincode         VARCHAR(16)     NOT NULL,
    bio             VARCHAR(500)    NULL,
    avatar_url      VARCHAR(255)    NULL,
    active          BOOLEAN         NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uk_users_email UNIQUE (email),
    INDEX idx_users_role (role),
    INDEX idx_users_location (district, town, pincode),
    INDEX idx_users_active (active)
) ENGINE=InnoDB;

-- 2. PLANT CATEGORIES
CREATE TABLE plant_categories (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name            VARCHAR(80)     NOT NULL,
    slug            VARCHAR(80)     NOT NULL,
    description     VARCHAR(400)    NULL,
    icon_name       VARCHAR(60)     NULL,
    display_order   INT             NOT NULL DEFAULT 0,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uk_plant_categories_name UNIQUE (name),
    CONSTRAINT uk_plant_categories_slug UNIQUE (slug)
) ENGINE=InnoDB;

-- 3. PLANTS
CREATE TABLE plants (
    id                  BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_id         BIGINT UNSIGNED NOT NULL,
    name                VARCHAR(140)    NOT NULL,
    scientific_name     VARCHAR(180)    NOT NULL,
    slug                VARCHAR(160)    NOT NULL,
    short_summary       VARCHAR(300)    NOT NULL,
    description         TEXT            NOT NULL,
    image_url           VARCHAR(255)    NULL,
    difficulty          ENUM('BEGINNER', 'INTERMEDIATE', 'ADVANCED') NOT NULL DEFAULT 'BEGINNER',
    growing_season      VARCHAR(80)     NOT NULL,
    ideal_temperature   VARCHAR(80)     NOT NULL,
    sunlight_req        VARCHAR(160)    NOT NULL,
    watering_freq       VARCHAR(160)    NOT NULL,
    soil_req            VARCHAR(255)    NOT NULL,
    pot_req             VARCHAR(255)    NOT NULL,
    fertilizer_rec      VARCHAR(255)    NOT NULL,
    propagation_methods VARCHAR(255)    NOT NULL,
    growing_duration    VARCHAR(100)    NOT NULL,
    harvest_info        TEXT            NULL,
    common_diseases     TEXT            NULL,
    prevention_methods  TEXT            NULL,
    featured            BOOLEAN         NOT NULL DEFAULT FALSE,
    is_demo_data        BOOLEAN         NOT NULL DEFAULT FALSE,
    created_by          BIGINT UNSIGNED NULL,
    created_at          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT uk_plants_slug UNIQUE (slug),
    CONSTRAINT fk_plants_category FOREIGN KEY (category_id) REFERENCES plant_categories(id) ON DELETE RESTRICT,
    CONSTRAINT fk_plants_created_by FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_plants_category (category_id),
    INDEX idx_plants_difficulty (difficulty),
    INDEX idx_plants_season (growing_season),
    INDEX idx_plants_featured (featured),
    INDEX idx_plants_name (name)
) ENGINE=InnoDB;

-- 4. GROWING GUIDES (10 structured steps per plant; supports expert submissions + admin review)
CREATE TABLE growing_guides (
    id                      BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    plant_id                BIGINT UNSIGNED NOT NULL,
    author_id               BIGINT UNSIGNED NULL,
    title                   VARCHAR(180)    NOT NULL,
    before_planting         TEXT            NOT NULL,
    seed_sapling_prep       TEXT            NOT NULL,
    soil_preparation        TEXT            NOT NULL,
    planting_procedure      TEXT            NOT NULL,
    watering_instructions   TEXT            NOT NULL,
    sunlight_instructions   TEXT            NOT NULL,
    fertilizer_instructions TEXT            NOT NULL,
    growth_stages_summary   TEXT            NOT NULL,
    pest_prevention         TEXT            NOT NULL,
    harvesting_maintenance  TEXT            NOT NULL,
    supporting_image_url    VARCHAR(255)    NULL,
    status                  ENUM('PENDING', 'APPROVED', 'REJECTED') NOT NULL DEFAULT 'APPROVED',
    is_expert_verified      BOOLEAN         NOT NULL DEFAULT FALSE,
    admin_notes             VARCHAR(400)    NULL,
    reviewed_by             BIGINT UNSIGNED NULL,
    reviewed_at             TIMESTAMP       NULL,
    created_at              TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_guides_plant FOREIGN KEY (plant_id) REFERENCES plants(id) ON DELETE CASCADE,
    CONSTRAINT fk_guides_author FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE SET NULL,
    CONSTRAINT fk_guides_reviewer FOREIGN KEY (reviewed_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_guides_plant_status (plant_id, status),
    INDEX idx_guides_author (author_id)
) ENGINE=InnoDB;

-- 5. PLANT GROWTH STAGES
CREATE TABLE plant_growth_stages (
    id                  BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    plant_id            BIGINT UNSIGNED NOT NULL,
    stage_order         INT             NOT NULL,
    stage_name          VARCHAR(100)    NOT NULL,
    duration_days       VARCHAR(60)     NOT NULL,
    description         TEXT            NOT NULL,
    care_tip            VARCHAR(300)    NULL,
    created_at          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_growth_stages_plant FOREIGN KEY (plant_id) REFERENCES plants(id) ON DELETE CASCADE,
    CONSTRAINT uk_plant_stage_order UNIQUE (plant_id, stage_order)
) ENGINE=InnoDB;

-- 6. BOOKS
CREATE TABLE books (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    title           VARCHAR(200)    NOT NULL,
    author          VARCHAR(160)    NOT NULL,
    category        VARCHAR(80)     NOT NULL,
    isbn            VARCHAR(32)     NULL,
    published_year  INT             NULL,
    pages           INT             NULL,
    description     TEXT            NOT NULL,
    cover_tone      VARCHAR(32)     NOT NULL DEFAULT '#315B43',
    external_url    VARCHAR(400)    NULL,
    link_label      VARCHAR(120)    NULL,
    is_demo_data    BOOLEAN         NOT NULL DEFAULT FALSE,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_books_title (title),
    INDEX idx_books_author (author),
    INDEX idx_books_category (category)
) ENGINE=InnoDB;

-- 7. PLANT <-> BOOKS JOIN
CREATE TABLE plant_books (
    plant_id        BIGINT UNSIGNED NOT NULL,
    book_id         BIGINT UNSIGNED NOT NULL,
    relevance_note  VARCHAR(240)    NULL,
    PRIMARY KEY (plant_id, book_id),
    CONSTRAINT fk_plant_books_plant FOREIGN KEY (plant_id) REFERENCES plants(id) ON DELETE CASCADE,
    CONSTRAINT fk_plant_books_book FOREIGN KEY (book_id) REFERENCES books(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 8. FAVORITE PLANTS & FAVORITE BOOKS
CREATE TABLE favorite_plants (
    user_id         BIGINT UNSIGNED NOT NULL,
    plant_id        BIGINT UNSIGNED NOT NULL,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, plant_id),
    CONSTRAINT fk_fav_plants_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_fav_plants_plant FOREIGN KEY (plant_id) REFERENCES plants(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE favorite_books (
    user_id         BIGINT UNSIGNED NOT NULL,
    book_id         BIGINT UNSIGNED NOT NULL,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, book_id),
    CONSTRAINT fk_fav_books_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_fav_books_book FOREIGN KEY (book_id) REFERENCES books(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 9. EXPERT APPLICATIONS
CREATE TABLE expert_applications (
    id                      BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id                 BIGINT UNSIGNED NULL,
    full_name               VARCHAR(120)    NOT NULL,
    email                   VARCHAR(180)    NOT NULL,
    phone                   VARCHAR(24)     NOT NULL,
    years_experience        INT             NOT NULL DEFAULT 1,
    expertise_areas         VARCHAR(255)    NOT NULL,
    qualification_details   TEXT            NOT NULL,
    description             TEXT            NOT NULL,
    status                  ENUM('PENDING', 'APPROVED', 'REJECTED') NOT NULL DEFAULT 'PENDING',
    admin_notes             VARCHAR(400)    NULL,
    reviewed_by             BIGINT UNSIGNED NULL,
    reviewed_at             TIMESTAMP       NULL,
    created_at              TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_expert_app_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    CONSTRAINT fk_expert_app_reviewer FOREIGN KEY (reviewed_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_expert_app_status (status),
    INDEX idx_expert_app_email (email)
) ENGINE=InnoDB;

-- 10. EXPERT TIPS
CREATE TABLE expert_tips (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    expert_id       BIGINT UNSIGNED NOT NULL,
    plant_id        BIGINT UNSIGNED NULL,
    title           VARCHAR(180)    NOT NULL,
    content         TEXT            NOT NULL,
    image_url       VARCHAR(255)    NULL,
    status          ENUM('PENDING', 'APPROVED', 'REJECTED') NOT NULL DEFAULT 'PENDING',
    admin_notes     VARCHAR(400)    NULL,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_expert_tips_expert FOREIGN KEY (expert_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_expert_tips_plant FOREIGN KEY (plant_id) REFERENCES plants(id) ON DELETE SET NULL,
    INDEX idx_expert_tips_status (status)
) ENGINE=InnoDB;

-- 11. NURSERY PROFILES
CREATE TABLE nursery_profiles (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    owner_id        BIGINT UNSIGNED NULL,
    owner_name      VARCHAR(120)    NOT NULL,
    nursery_name    VARCHAR(180)    NOT NULL,
    email           VARCHAR(180)    NOT NULL,
    phone           VARCHAR(24)     NOT NULL,
    address         VARCHAR(300)    NOT NULL,
    district        VARCHAR(100)    NOT NULL,
    town            VARCHAR(100)    NOT NULL,
    pincode         VARCHAR(16)     NOT NULL,
    description     TEXT            NOT NULL,
    opening_hours   VARCHAR(120)    NULL DEFAULT 'Mon–Sat, 8:00 AM – 6:30 PM',
    status          ENUM('PENDING', 'APPROVED', 'REJECTED', 'SUSPENDED') NOT NULL DEFAULT 'PENDING',
    is_demo_data    BOOLEAN         NOT NULL DEFAULT FALSE,
    admin_notes     VARCHAR(400)    NULL,
    reviewed_by     BIGINT UNSIGNED NULL,
    reviewed_at     TIMESTAMP       NULL,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_nursery_owner FOREIGN KEY (owner_id) REFERENCES users(id) ON DELETE SET NULL,
    CONSTRAINT fk_nursery_reviewer FOREIGN KEY (reviewed_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_nursery_status (status),
    INDEX idx_nursery_location (district, town, pincode),
    INDEX idx_nursery_name (nursery_name)
) ENGINE=InnoDB;

-- 12. NURSERY PLANTS (Inventory)
CREATE TABLE nursery_plants (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nursery_id      BIGINT UNSIGNED NOT NULL,
    plant_id        BIGINT UNSIGNED NULL,
    plant_name      VARCHAR(140)    NOT NULL,
    price           DECIMAL(10, 2)  NOT NULL,
    stock_quantity  INT             NOT NULL DEFAULT 0,
    available       BOOLEAN         NOT NULL DEFAULT TRUE,
    image_url       VARCHAR(255)    NULL,
    notes           VARCHAR(300)    NULL,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_nursery_plants_nursery FOREIGN KEY (nursery_id) REFERENCES nursery_profiles(id) ON DELETE CASCADE,
    CONSTRAINT fk_nursery_plants_plant FOREIGN KEY (plant_id) REFERENCES plants(id) ON DELETE SET NULL,
    INDEX idx_nursery_plants_lookup (nursery_id, available),
    INDEX idx_nursery_plants_name (plant_name)
) ENGINE=InnoDB;

-- 13. NURSERY ENQUIRIES
CREATE TABLE nursery_enquiries (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nursery_id      BIGINT UNSIGNED NOT NULL,
    user_id         BIGINT UNSIGNED NULL,
    sender_name     VARCHAR(120)    NOT NULL,
    sender_phone    VARCHAR(24)     NOT NULL,
    sender_email    VARCHAR(180)    NULL,
    message         TEXT            NOT NULL,
    response        TEXT            NULL,
    status          ENUM('OPEN', 'RESPONDED', 'CLOSED') NOT NULL DEFAULT 'OPEN',
    responded_at    TIMESTAMP       NULL,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_enquiry_nursery FOREIGN KEY (nursery_id) REFERENCES nursery_profiles(id) ON DELETE CASCADE,
    CONSTRAINT fk_enquiry_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_enquiry_nursery_status (nursery_id, status)
) ENGINE=InnoDB;

-- 14. NURSERY SUGGESTIONS (User-submitted nurseries pending admin review)
CREATE TABLE nursery_suggestions (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    submitted_by    BIGINT UNSIGNED NULL,
    nursery_name    VARCHAR(180)    NOT NULL,
    owner_name      VARCHAR(120)    NULL,
    phone           VARCHAR(24)     NOT NULL,
    email           VARCHAR(180)    NULL,
    address         VARCHAR(300)    NOT NULL,
    district        VARCHAR(100)    NOT NULL,
    town            VARCHAR(100)    NOT NULL,
    pincode         VARCHAR(16)     NOT NULL,
    description     TEXT            NULL,
    status          ENUM('PENDING', 'APPROVED', 'REJECTED') NOT NULL DEFAULT 'PENDING',
    admin_notes     VARCHAR(400)    NULL,
    reviewed_by     BIGINT UNSIGNED NULL,
    reviewed_at     TIMESTAMP       NULL,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_suggestion_user FOREIGN KEY (submitted_by) REFERENCES users(id) ON DELETE SET NULL,
    CONSTRAINT fk_suggestion_reviewer FOREIGN KEY (reviewed_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_suggestion_status (status)
) ENGINE=InnoDB;

-- 15. USER GARDEN
CREATE TABLE user_garden (
    id                  BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id             BIGINT UNSIGNED NOT NULL,
    plant_id            BIGINT UNSIGNED NOT NULL,
    nickname            VARCHAR(120)    NULL,
    planting_date       DATE            NOT NULL,
    location_label      VARCHAR(120)    NOT NULL,
    current_stage       VARCHAR(80)     NOT NULL DEFAULT 'Seedling',
    health_status       ENUM('THRIVING', 'HEALTHY', 'NEEDS_ATTENTION', 'STRUGGLING') NOT NULL DEFAULT 'HEALTHY',
    notes               TEXT            NULL,
    cover_image_url     VARCHAR(255)    NULL,
    created_at          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_user_garden_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_user_garden_plant FOREIGN KEY (plant_id) REFERENCES plants(id) ON DELETE RESTRICT,
    INDEX idx_user_garden_user (user_id)
) ENGINE=InnoDB;

-- 16. GROWTH UPDATES
CREATE TABLE growth_updates (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    garden_id       BIGINT UNSIGNED NOT NULL,
    user_id         BIGINT UNSIGNED NOT NULL,
    stage_label     VARCHAR(80)     NOT NULL,
    health_status   ENUM('THRIVING', 'HEALTHY', 'NEEDS_ATTENTION', 'STRUGGLING') NOT NULL DEFAULT 'HEALTHY',
    note            TEXT            NOT NULL,
    image_url       VARCHAR(255)    NULL,
    recorded_date   DATE            NOT NULL,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_growth_updates_garden FOREIGN KEY (garden_id) REFERENCES user_garden(id) ON DELETE CASCADE,
    CONSTRAINT fk_growth_updates_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_growth_updates_garden (garden_id, recorded_date)
) ENGINE=InnoDB;

-- 17. CARE REMINDERS
CREATE TABLE care_reminders (
    id                  BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id             BIGINT UNSIGNED NOT NULL,
    garden_id           BIGINT UNSIGNED NULL,
    title               VARCHAR(160)    NOT NULL,
    reminder_type       ENUM('WATERING', 'FERTILIZER', 'PRUNING', 'CUSTOM') NOT NULL DEFAULT 'WATERING',
    frequency_days      INT             NOT NULL DEFAULT 2,
    next_due_date       DATE            NOT NULL,
    notes               VARCHAR(300)    NULL,
    completed           BOOLEAN         NOT NULL DEFAULT FALSE,
    last_completed_at   TIMESTAMP       NULL,
    created_at          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_reminders_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_reminders_garden FOREIGN KEY (garden_id) REFERENCES user_garden(id) ON DELETE SET NULL,
    INDEX idx_reminders_user_due (user_id, completed, next_due_date)
) ENGINE=InnoDB;

-- 18. COMMUNITY POSTS
CREATE TABLE community_posts (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    author_id       BIGINT UNSIGNED NOT NULL,
    plant_id        BIGINT UNSIGNED NULL,
    title           VARCHAR(180)    NOT NULL,
    content         TEXT            NOT NULL,
    post_type       ENUM('EXPERIENCE', 'QUESTION', 'SHOWCASE', 'TIP') NOT NULL DEFAULT 'EXPERIENCE',
    image_url       VARCHAR(255)    NULL,
    hidden          BOOLEAN         NOT NULL DEFAULT FALSE,
    is_demo_data    BOOLEAN         NOT NULL DEFAULT FALSE,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_posts_author FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_posts_plant FOREIGN KEY (plant_id) REFERENCES plants(id) ON DELETE SET NULL,
    INDEX idx_posts_created (created_at),
    INDEX idx_posts_hidden (hidden),
    INDEX idx_posts_type (post_type)
) ENGINE=InnoDB;

-- 19. POST LIKES
CREATE TABLE post_likes (
    post_id         BIGINT UNSIGNED NOT NULL,
    user_id         BIGINT UNSIGNED NOT NULL,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (post_id, user_id),
    CONSTRAINT fk_post_likes_post FOREIGN KEY (post_id) REFERENCES community_posts(id) ON DELETE CASCADE,
    CONSTRAINT fk_post_likes_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 20. POST COMMENTS (supports nested replies via parent_comment_id)
CREATE TABLE post_comments (
    id                  BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    post_id             BIGINT UNSIGNED NOT NULL,
    author_id           BIGINT UNSIGNED NOT NULL,
    parent_comment_id   BIGINT UNSIGNED NULL,
    content             TEXT            NOT NULL,
    hidden              BOOLEAN         NOT NULL DEFAULT FALSE,
    created_at          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_comments_post FOREIGN KEY (post_id) REFERENCES community_posts(id) ON DELETE CASCADE,
    CONSTRAINT fk_comments_author FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_comments_parent FOREIGN KEY (parent_comment_id) REFERENCES post_comments(id) ON DELETE CASCADE,
    INDEX idx_comments_post (post_id, created_at)
) ENGINE=InnoDB;

-- 21. PLANT REVIEWS
CREATE TABLE plant_reviews (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    plant_id        BIGINT UNSIGNED NOT NULL,
    user_id         BIGINT UNSIGNED NOT NULL,
    rating          TINYINT         NOT NULL,
    title           VARCHAR(140)    NULL,
    comment         TEXT            NOT NULL,
    image_url       VARCHAR(255)    NULL,
    hidden          BOOLEAN         NOT NULL DEFAULT FALSE,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT chk_plant_review_rating CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT fk_plant_reviews_plant FOREIGN KEY (plant_id) REFERENCES plants(id) ON DELETE CASCADE,
    CONSTRAINT fk_plant_reviews_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_plant_reviews_plant (plant_id, hidden)
) ENGINE=InnoDB;

-- 22. NURSERY REVIEWS
CREATE TABLE nursery_reviews (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nursery_id      BIGINT UNSIGNED NOT NULL,
    user_id         BIGINT UNSIGNED NOT NULL,
    rating          TINYINT         NOT NULL,
    comment         TEXT            NOT NULL,
    hidden          BOOLEAN         NOT NULL DEFAULT FALSE,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT chk_nursery_review_rating CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT fk_nursery_reviews_nursery FOREIGN KEY (nursery_id) REFERENCES nursery_profiles(id) ON DELETE CASCADE,
    CONSTRAINT fk_nursery_reviews_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_nursery_reviews_nursery (nursery_id, hidden)
) ENGINE=InnoDB;

-- 23. NOTIFICATIONS
CREATE TABLE notifications (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id         BIGINT UNSIGNED NOT NULL,
    type            VARCHAR(60)     NOT NULL,
    title           VARCHAR(160)    NOT NULL,
    message         VARCHAR(500)    NOT NULL,
    link_url        VARCHAR(255)    NULL,
    is_read         BOOLEAN         NOT NULL DEFAULT FALSE,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_notifications_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_notifications_user_read (user_id, is_read, created_at)
) ENGINE=InnoDB;

-- 24. REPORTS
CREATE TABLE reports (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    reporter_id     BIGINT UNSIGNED NULL,
    target_type     ENUM('POST', 'COMMENT', 'PLANT_REVIEW', 'NURSERY_REVIEW', 'NURSERY') NOT NULL,
    target_id       BIGINT UNSIGNED NOT NULL,
    reason          VARCHAR(140)    NOT NULL,
    details         TEXT            NULL,
    status          ENUM('OPEN', 'RESOLVED', 'DISMISSED') NOT NULL DEFAULT 'OPEN',
    resolved_by     BIGINT UNSIGNED NULL,
    resolution_note VARCHAR(400)    NULL,
    resolved_at     TIMESTAMP       NULL,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_reports_reporter FOREIGN KEY (reporter_id) REFERENCES users(id) ON DELETE SET NULL,
    CONSTRAINT fk_reports_resolver FOREIGN KEY (resolved_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_reports_status (status)
) ENGINE=InnoDB;

-- 25. AUDIT LOGS
CREATE TABLE audit_logs (
    id              BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    actor_id        BIGINT UNSIGNED NULL,
    actor_email     VARCHAR(180)    NULL,
    action          VARCHAR(100)    NOT NULL,
    entity_type     VARCHAR(80)     NOT NULL,
    entity_id       BIGINT UNSIGNED NULL,
    summary         VARCHAR(500)    NOT NULL,
    ip_address      VARCHAR(64)     NULL,
    created_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_audit_actor FOREIGN KEY (actor_id) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_audit_created (created_at),
    INDEX idx_audit_action (action)
) ENGINE=InnoDB;

-- 26. PLATFORM SETTINGS
CREATE TABLE platform_settings (
    setting_key     VARCHAR(100)    PRIMARY KEY,
    setting_value   VARCHAR(500)    NOT NULL,
    description     VARCHAR(255)    NULL,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;
