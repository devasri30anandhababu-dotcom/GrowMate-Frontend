# Frontend Architecture

GrowMate uses pure HTML5, CSS3, and modular Vanilla JavaScript with zero framework overhead.

## Core Modules

- \js/api.js\ — Wrapper around \etch()\ that handles JSON serialization, same-origin session cookies, and \X-XSRF-TOKEN\ CSRF headers.
- \js/ui.js\ — Mounts the shared navigation bar, footer, mobile drawer, Light/Dark theme persistence (\localStorage\), toast notifications, and automatic show/hide password eye toggles.
- \css/styles.css\ — Responsive grid layouts, card editorial styles, modals, dashboard shell, and dark theme variable overrides.

## Auth Flow

1. Unauthenticated visitors on \/\ see the detailed introduction landing page.
2. Internal pages (\plants.html\, \
urseries.html\, \ooks.html\, \community.html\, \user-dashboard.html\) redirect to \/login.html\ if signed out.
3. Authenticated users get full access to the 5 core gardening sections plus Profile & Settings.
