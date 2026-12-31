-- GrowMate DB Module 03: Growing Guides & Growth Stages
USE growmate_db;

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
