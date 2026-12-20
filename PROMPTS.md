# Museora — A-to-Z Development Prompts (18 Key Prompts)

This document summarizes the **18 core English prompts** used to design, build, test, package, and deploy **Museora (Cultural Museum Activity Book — Project ID: 2526J0837)** from scratch.

---

### 1. Project Initialization & Environment Verification
> Inspect the local Windows development environment for Flutter, Dart, Android SDK, Java 17, CMake, Ninja, g++, SQLite3, and Git. Create the separated `Museora/` folder structure (`frontend/`, `backend/`, `database/`, `scripts/`, `docs/`, `preview/`, `releases/`).

### 2. SQLite Database Schema & Educational Seed Data
> Design `database/schema.sql` and `database/seed.sql` for SQLite3 with 13 tables (`museums`, `cultural_artifacts`, `heritage_categories`, `activity_books`, `activities`, `quiz_questions`, `quiz_results`, `bookmarks`, `personal_notes`, `user_progress`, `achievements`, `timeline_entries`, `app_settings`) and populate 10 museums, 40 artifacts, 10 categories, 5 activity books, 20 activities, 50 quizzes, 15 timeline entries, and 10 badges with emphasis on Tamil Nadu and Indian heritage.

### 3. C++17 Crow REST API Backend & Prepared Statements
> Implement a genuine C++17 REST API server in `backend/` using Crow v1.3.5, Standalone Asio, `nlohmann/json`, CMake, and SQLite3 prepared statements. Expose `/api/health`, `/api/museums`, `/api/artifacts`, `/api/categories`, `/api/activity-books`, `/api/activities`, `/api/timeline`, `/api/quizzes`, `/api/quiz/submit`, `/api/search`, `/api/bookmarks`, `/api/notes`, `/api/progress`, and `/api/achievements` with `X-Installation-Id` data isolation.

### 4. Backend Unit Tests & Live REST API Verification
> Write `backend/tests/test_backend.cpp` using CTest to validate database auto-initialization, seeded counts, search queries, per-installation isolation, quiz scoring, and achievement unlocking, and verify live HTTP responses against `museora_server.exe`.

### 5. Flutter Android Project & Material Design 3 Heritage Theme
> Initialize the Flutter Android project (`com.museora.app`) with custom Museora launcher icons, cultural illustration assets, and Material Design 3 light/dark themes using Heritage Brown (`#795548`), Antique Gold (`#C49A45`), Ivory Cream (`#FAF6ED`), Terracotta (`#B85C38`), and Dark Charcoal (`#252525`).

### 6. Data Models, Riverpod State & Offline-First Storage
> Create immutable Dart models (`models.dart`), `sqflite` local storage (`local_db_service.dart`), `Dio` REST client (`api_service.dart`), bundled offline JSON (`museora_bundle.json`), and Riverpod providers (`app_providers.dart`) so Museora works seamlessly offline and syncs when the C++ backend is available.

### 7. Splash, Onboarding & 5-Tab Bottom Navigation
> Build an animated Museora Splash screen, a 3-page Onboarding flow (`Skip`, `Next`, `Get Started`), and a `GoRouter` `StatefulShellRoute` 5-tab navigation shell (`Home`, `Explore`, `Activities`, `Journal`, `Profile`) with preserved tab state.

### 8. Home Dashboard & Global Search
> Implement the Home screen with personalized greeting, quick search bar, learning progress tracker, Artifact of the Day card, Daily Learning Activity card, Featured Museums carousel, Heritage Categories, and a Global Search screen with category filters, recent searches, and topic suggestions.

### 9. Museum Explorer & Cultural Artifact Gallery
> Build the Explore screen with Museum Explorer and Artifact Gallery tabs, category filter chips, Museum Detail screen (background, collections, cultural significance, source references, related artifacts, bookmarking), and Artifact Detail screen (period, origin, material, facts, study note shortcut).

### 10. Interactive Activity Book Engine
> Implement the Activity Books hub and interactive Activity Runner supporting all 10 activity types (`identify_artifact`, `match_period`, `mcq`, `true_false`, `fill_blank`, `puzzle`, `timeline_order`, `checklist`, `observation`, `reflection`) with hints, immediate feedback, explanations, and point tracking.

### 11. Heritage Quiz Engine & Score History
> Create the Quiz screen with category and difficulty filters, interactive question flow, immediate answer explanations, percentage score calculation, retry option, and persistent quiz history.

### 12. 15-Era Historical Timeline & Museum Visit Checklist
> Build the chronological Historical Timeline screen spanning 15 eras (Mature Harappan, Keeladi Sangam, Pallava, Chola, Nayak, and Modern Digital Heritage) and a Museum Visit Checklist screen to add tasks, mark completion, and record field observations.

### 13. My Heritage Journal, Bookmarks & PDF Export
> Implement My Heritage Journal with create/edit/delete notes, category filtering, a Bookmarks manager, and real PDF export (`pdf` & `printing` packages) to generate a shareable personal reference document.

### 14. Profile, Settings & Progress Achievements
> Create the Profile & Settings screen (editable explorer name, Dark Mode toggle, learning reminders, offline mode toggle, reset learning progress, project & privacy info) and a Progress & Achievements screen displaying all 10 unlockable badges.

### 15. English-Only UI & Mobile Alignment Polish
> Standardize the UI to clean English-only strings, remove extraneous Profile API test clutter, and refine typography line-heights, card ratios, button layouts, and text overflow handling across all mobile screens.

### 16. One-Click Localhost Launcher & iPhone-Framed Preview
> Add `Launch_Museora.bat` to launch both the C++17 REST API backend and the localhost preview in a single double-click, serving `preview/index.html` with a clean iPhone frame and dedicated top status bar.

### 17. Automated Flutter Testing & Release Android APK
> Run `dart format`, `flutter analyze`, `flutter test` (`models_test.dart` and `widget_test.dart`), and build the signed/release Android APK copied to `releases/Museora-v1.0.0.apk`.

### 18. Documentation, GitHub Repository & Release Publishing
> Generate architecture, ER, and workflow diagrams (`docs/ARCHITECTURE.md`), API reference (`docs/API_DOCUMENTATION.md`), testing report (`docs/TESTING_REPORT.md`), complete operating guide (`README.md`), and publish the repository and `v1.0.0` APK release to GitHub.
