-- GrowMate DB Module 09: Plant & Nursery Reviews
USE growmate_db;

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
