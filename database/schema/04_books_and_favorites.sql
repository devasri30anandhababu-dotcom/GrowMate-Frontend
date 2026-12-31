-- GrowMate DB Module 04: Gardening Books & User Favorites
USE growmate_db;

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
