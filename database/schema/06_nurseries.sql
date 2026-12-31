-- GrowMate DB Module 06: Nursery Profiles, Inventory, Enquiries & Suggestions
USE growmate_db;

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
