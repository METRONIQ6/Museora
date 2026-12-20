# Museora — Cultural Museum Activity Book (v1.0.0)

**Museora** is a production-ready, offline-first **Android mobile application** (`com.museora.app`) powered by **Flutter (Dart)**, a genuine **C++17 REST API backend (Crow + Asio)**, and **SQLite**, designed to help learners discover, explore, and preserve cultural museum heritage—with special emphasis on **Tamil Nadu heritage, Sangam literature, Keeladi archaeology, Chola bronzes, and Indian & global civilizations**.

---

## Project Information

- **Project ID:** 2526J0837
- **Application Name:** Museora (`com.museora.app`)
- **Domain:** Culture & Heritage
- **Project Title:** Cultural Museum Activity Book
- **Class:** II B.Sc.IT - A
- **Current Version:** `1.0.0` (Build `+1`)
- **Release APK:** `releases/Museora-v1.0.0.apk`

---

## One-Click Localhost Run (C++ Backend + Mobile Frame Preview)

Double-click **[Launch_Museora.bat](Launch_Museora.bat)** in the project root!

A single click automatically launches **both**:
1. **C++17 Crow REST API + SQLite3 Backend** on `http://127.0.0.1:18080`
2. **Mobile-Framed Localhost Preview** (`http://127.0.0.1:18080`) featuring:
   - **Android Mobile Frame** & **iPhone Mobile Frame** toggle
   - **Live C++ REST API Status** indicator (`/api/health`)
   - **Direct Android APK Download** (`http://127.0.0.1:18080/download/Museora-v1.0.0.apk`)

---

## Key Features

- **10 Curated Museum Profiles**: Government Museum Chennai, National Museum New Delhi, Indian Museum Kolkata, Salar Jung Museum, Thanjavur Art Gallery, Keeladi Site Museum, British Museum, Musée du Louvre, The Met, and Madurai Heritage Museum.
- **40 Cultural Artifacts & 10 Heritage Categories**: Detailed historical period, origin, material, cultural significance, interesting facts, and source references.
- **Interactive Activity Book (5 Books, 20 Activities)**: Identify artifact, match historical periods, MCQ, True/False, fill in the blanks, puzzles, timeline ordering, checklists, observations, and reflections—with hints, immediate feedback, explanations, and points.
- **50-Question Heritage Quiz**: Filterable by category and difficulty, with score calculation, explanations, retry, and quiz history.
- **15-Era Historical Timeline**: Chronological journey from Harappan Civilization and Keeladi Sangam Age through Pallava, Chola, Nayak, and Modern Digital Heritage.
- **My Heritage Journal & Visit Checklist**: Create/edit/delete personal notes, manage museum visit checklists, save bookmarks, and export notes as a **PDF reference**.
- **Bilingual & Theme Support**: English & Tamil (`தமிழ்`) interface switching, Light & Dark modes, and full offline functionality.

---

## Technology Stack

| Layer | Technology |
|---|---|
| **Mobile App** | Flutter 3.50, Dart 3.14, Material Design 3 |
| **State & Routing** | Riverpod (`flutter_riverpod`), `go_router` |
| **Networking & Storage** | Dio, SQLite (`sqflite`), `shared_preferences`, `pdf` / `printing` |
| **C++ Backend** | C++17, Crow v1.3.5, Standalone Asio, `nlohmann/json` |
| **Database & Build** | SQLite3 (prepared statements, WAL mode, `X-Installation-Id` isolation), CMake 3.22, Ninja |
| **CI/CD** | GitHub Actions (`.github/workflows/ci.yml`) |

---

## Project Folder Structure

```text
Museora/
├── Launch_Museora.bat         # One-click Windows launcher (C++ API + Mobile Preview)
├── preview/                   # Android & iPhone mobile-frame localhost preview
├── frontend/                  # Flutter Android & Web project
│   ├── android/               # Android Gradle & Manifest (com.museora.app)
│   ├── assets/                # Bundled JSON dataset, logo, cultural illustrations
│   ├── lib/                   # Screens, models, providers, repositories, services
│   └── test/                  # Unit & widget tests
├── backend/                   # C++17 REST API server
│   ├── controllers/           # ApiController.hpp
│   ├── include/               # Database.hpp, JsonHelper.hpp, Logger.hpp
│   ├── routes/                # Routes.hpp (REST API + preview + APK download)
│   ├── services/              # HeritageService.hpp
│   ├── src/                   # main.cpp, Database.cpp, HeritageService.cpp
│   └── tests/                 # test_backend.cpp (CTest)
├── database/                  # schema.sql & seed.sql
├── scripts/                   # Windows (.ps1) & Linux (.sh) automation scripts
├── docs/                      # Architecture, ER diagrams, API & testing docs
├── releases/                  # Museora-v1.0.0.apk
└── .github/workflows/ci.yml   # Automated C++ & Flutter CI
```

---

## Android APK Installation

Download `releases/Museora-v1.0.0.apk` (from the GitHub Release, `releases/` folder, or the localhost preview's **Download Android APK** button) and install it on your Android device:

```bash
adb install -r releases/Museora-v1.0.0.apk
```

- **Offline Ready**: All 10 museums, 40 artifacts, 20 activities, 50 quizzes, bookmarks, checklists, and PDF journal exports work offline without any server.
- **Live C++ Sync**: When running the C++ backend on your PC, set the Backend URL in **Profile -> C++ Backend URL** (e.g., `http://10.0.2.2:18080` for emulator or `http://<YOUR_PC_IP>:18080` for a physical phone).

---

## Documentation
- [System Architecture, ER & Workflow Diagrams](docs/ARCHITECTURE.md)
- [C++ REST API Documentation](docs/API_DOCUMENTATION.md)
- [Installation & User Guide](docs/INSTALLATION_AND_USER_GUIDE.md)
- [Testing & QA Report](docs/TESTING_REPORT.md)
