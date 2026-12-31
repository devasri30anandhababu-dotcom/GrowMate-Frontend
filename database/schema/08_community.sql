-- GrowMate DB Module 08: Community Posts, Likes & Nested Comments
USE growmate_db;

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
