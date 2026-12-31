# GrowMate — Frontend

A calm, botanical editorial frontend for **GrowMate**, a home-gardening and local nursery community platform built with **HTML5, CSS3, and Vanilla JavaScript**.

## Highlights

- **Gated Intro Landing Page** — Detailed botanical overview before sign-in; full platform unlocks after authentication.
- **24 Plant Profiles & 10-Step Guides** — Filter by category, difficulty, sunlight, and season; save favorites to your profile.
- **Local Nursery Directory** — Search by district, town, pincode, or plant stock; send enquiries, rate & comment, and suggest new nurseries.
- **Gardening Books Library** — Read summaries, save favorites, and submit 1–5 star ratings and opinions.
- **Community Journal** — Publish updates, upload photos, like posts, and reply to comments.
- **My Garden Tracker** — Track catalog plants **or custom Other plant names**, log growth updates, and schedule care reminders.
- **Gardener, Partner & Admin Consoles** — Manage saved items, edit profile, switch **Light / Dark theme**, share website link, add new nurseries, and approve submissions.
- **Security UX** — Password show/hide toggle across all forms, forgot-password reset flow, CSRF header attachment, and session cookies.

## Project Structure

\\\	ext
.
├── index.html               # Intro landing page & authenticated home
├── login.html               # Sign in & Forgot Password modal
├── register.html            # Gardener, Nursery Owner & Expert registration
├── plants.html              # Plant Explorer with filters & favorites
├── plant-details.html       # 10-step growing guide & plant reviews
├── nurseries.html           # Nursery directory, enquiry, ratings & suggestions
├── books.html               # Gardening books library & Read/Rate modal
├── community.html           # Community journal with likes & replies
├── my-garden.html           # Personal tracker with custom "Other" plant option
├── user-dashboard.html      # 5 core sections + Profile & Settings
├── partner-dashboard.html   # Nursery & Expert portal
├── admin-dashboard.html     # Admin console with Add Nursery & Approvals
├── css/styles.css           # Botanical design tokens + Dark/Light themes
├── js/api.js                # Fetch API client (session + CSRF)
├── js/ui.js                 # Shared header, footer, theme & password toggle
└── assets/images/           # Bundled local botanical editorial photography
\\\

## Author

Built by **Devasri Anandhababu** — [@devasri30anandhababu-dotcom](https://github.com/devasri30anandhababu-dotcom)
