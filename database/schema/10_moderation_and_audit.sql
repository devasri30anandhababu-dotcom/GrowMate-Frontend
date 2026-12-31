-- GrowMate DB Module 10: Notifications, Reports & Audit Logs
USE growmate_db;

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
