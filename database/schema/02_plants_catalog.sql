-- GrowMate DB Module 02: Plant Categories & Plants Catalog
USE growmate_db;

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
