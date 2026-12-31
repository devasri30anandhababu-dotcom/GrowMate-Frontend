-- GrowMate DB Module 00: Database initialization & clean reset order

-- ============================================================================
-- GrowMate - Complete MySQL 8 Relational Database Schema
-- Database: growmate_db
-- Charset: utf8mb4 / Collation: utf8mb4_unicode_ci
-- ============================================================================

CREATE DATABASE IF NOT EXISTS growmate_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE growmate_db;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS reports;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS nursery_enquiries;
DROP TABLE IF EXISTS nursery_reviews;
DROP TABLE IF EXISTS plant_reviews;
DROP TABLE IF EXISTS post_comments;
DROP TABLE IF EXISTS post_likes;
DROP TABLE IF EXISTS community_posts;
DROP TABLE IF EXISTS care_reminders;
DROP TABLE IF EXISTS growth_updates;
DROP TABLE IF EXISTS user_garden;
DROP TABLE IF EXISTS favorite_books;
DROP TABLE IF EXISTS favorite_plants;
DROP TABLE IF EXISTS plant_books;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS plant_growth_stages;
DROP TABLE IF EXISTS growing_guides;
DROP TABLE IF EXISTS nursery_plants;
DROP TABLE IF EXISTS nursery_suggestions;
DROP TABLE IF EXISTS nursery_profiles;
DROP TABLE IF EXISTS expert_applications;
DROP TABLE IF EXISTS expert_tips;
DROP TABLE IF EXISTS plants;
DROP TABLE IF EXISTS plant_categories;
DROP TABLE IF EXISTS platform_settings;
DROP TABLE IF EXISTS users;

SET FOREIGN_KEY_CHECKS = 1;
