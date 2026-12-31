-- GrowMate DB Module 05: Expert Applications & Tips
USE growmate_db;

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
