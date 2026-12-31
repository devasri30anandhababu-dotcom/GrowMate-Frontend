-- GrowMate DB Module 07: User Garden, Growth Updates & Care Reminders
USE growmate_db;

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
