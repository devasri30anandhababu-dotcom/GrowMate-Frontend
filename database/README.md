# GrowMate Database (`growmate_db`)

Relational **MySQL 8** database schema, modular DDL migrations, demonstration seed data, reporting views, and reference queries for the **GrowMate** gardening platform.

- **Charset:** `utf8mb4`
- **Collation:** `utf8mb4_unicode_ci`
- **Engine:** `InnoDB`
- **Total Tables:** 26

> [!NOTE]
> No production credentials or admin passwords are stored in SQL files. Admin bootstrapping is handled via environment variables (`GROWMATE_ADMIN_EMAIL` / `GROWMATE_ADMIN_PASSWORD`). All seeded nurseries are explicitly flagged with `is_demo_data = TRUE`.

## Directory Structure

```text
database/
├── schema.sql                       # Combined full schema (single-shot setup)
├── sample-data.sql                  # Combined sample data (single-shot seed)
├── schema/                          # Modular DDL scripts (ordered 00–10)
│   ├── 00_init_database.sql
│   ├── 01_users_and_settings.sql
│   ├── 02_plants_catalog.sql
│   ├── 03_guides_and_stages.sql
│   ├── 04_books_and_favorites.sql
│   ├── 05_experts.sql
│   ├── 06_nurseries.sql
│   ├── 07_garden_and_care.sql
│   ├── 08_community.sql
│   ├── 09_reviews.sql
│   └── 10_moderation_and_audit.sql
├── seeds/                           # Modular seed scripts (ordered 01–05)
│   ├── 01_settings_and_categories.sql
│   ├── 02_plants_catalog.sql
│   ├── 03_guides_and_stages.sql
│   ├── 04_books_and_mapping.sql
│   └── 05_nurseries_and_inventory.sql
├── views/
│   └── 01_reporting_views.sql       # Read-only catalog, inventory, rating & moderation views
└── queries/
    └── common_queries.sql           # Reference queries & post-seed row count checks
```

## Quick Setup (Modular Order)

Run the schema modules in numeric order, then seeds, then views:

```bash
for f in database/schema/*.sql; do mysql -u root -p < "$f"; done
for f in database/seeds/*.sql;  do mysql -u root -p < "$f"; done
mysql -u root -p < database/views/01_reporting_views.sql
```

Alternatively, for a single-shot setup using the combined files:

```bash
mysql -u root -p < database/schema.sql
mysql -u root -p < database/sample-data.sql
```

## Core Relationships

```mermaid
erDiagram
    plant_categories ||--o{ plants : categorizes
    plants ||--o{ growing_guides : has
    plants ||--o{ plant_growth_stages : defines
    plants ||--o{ plant_books : links
    books ||--o{ plant_books : referenced_by
    users ||--o{ user_garden : owns
    plants ||--o{ user_garden : planted_in
    user_garden ||--o{ growth_updates : tracks
    user_garden ||--o{ care_reminders : schedules
    users ||--o{ nursery_profiles : manages
    nursery_profiles ||--o{ nursery_plants : stocks
    nursery_profiles ||--o{ nursery_enquiries : receives
    users ||--o{ community_posts : authors
    community_posts ||--o{ post_likes : receives
    community_posts ||--o{ post_comments : contains
    plants ||--o{ plant_reviews : reviewed_in
    nursery_profiles ||--o{ nursery_reviews : reviewed_in
```

## Table Reference

| Module | Tables |
| :--- | :--- |
| Users & Settings | `users`, `platform_settings` |
| Plants Catalog | `plant_categories`, `plants` |
| Guides & Stages | `growing_guides`, `plant_growth_stages` |
| Books & Favorites | `books`, `plant_books`, `favorite_plants`, `favorite_books` |
| Experts | `expert_applications`, `expert_tips` |
| Nurseries | `nursery_profiles`, `nursery_plants`, `nursery_enquiries`, `nursery_suggestions` |
| Personal Garden | `user_garden`, `growth_updates`, `care_reminders` |
| Community | `community_posts`, `post_likes`, `post_comments` |
| Reviews | `plant_reviews`, `nursery_reviews` |
| Moderation & Audit | `notifications`, `reports`, `audit_logs` |
