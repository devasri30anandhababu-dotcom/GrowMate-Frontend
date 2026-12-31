-- GrowMate DB Module 01: Users & Platform Settings
USE growmate_db;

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

-- 26. PLATFORM SETTINGS
CREATE TABLE platform_settings (
    setting_key     VARCHAR(100)    PRIMARY KEY,
    setting_value   VARCHAR(500)    NOT NULL,
    description     VARCHAR(255)    NULL,
    updated_at      TIMESTAMP       NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;
