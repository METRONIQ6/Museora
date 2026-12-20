# Museora — Cultural Museum Activity Book (v1.0.0)

**Museora** is a full-stack, offline-first **Android mobile application** (`com.museora.app`) built with **Flutter (Dart)**, a genuine **C++17 REST API backend (Crow + Asio)**, and **SQLite**, designed to help learners discover, explore, and preserve cultural museum heritage—with special emphasis on **Tamil Nadu heritage, Sangam literature, Keeladi archaeology, Chola bronzes, and Indian & global civilizations**.

---

## Project Information

- **Project ID:** 2526J0837
- **Application Name:** Museora (`com.museora.app`)
- **Domain:** Culture & Heritage
- **Project Title:** Cultural Museum Activity Book
- **Class:** II B.Sc.IT - A
- **Current Version:** `1.0.0`
- **GitHub Repository:** https://github.com/METRONIQ6/Museora
- **Release APK:** https://github.com/METRONIQ6/Museora/releases/tag/v1.0.0 (`releases/Museora-v1.0.0.apk`)
- **Development Prompts (A–Z):** See [PROMPTS.md](PROMPTS.md)

---

## How to Run & Operate Museora (Step-by-Step)

### Option A: One-Click Localhost Launch (iPhone Frame + C++ Backend)
1. Open the `Museora` folder and **double-click `Launch_Museora.bat`**.
2. This single action automatically starts:
   - The **C++17 Crow REST API + SQLite3 Backend** on `http://127.0.0.1:18080`
   - The **iPhone-Framed Localhost Preview** at `http://127.0.0.1:18080` (opens automatically in your default browser).

### Option B: Install & Operate on an Android Phone
1. Download `Museora-v1.0.0.apk` from the [GitHub Release](https://github.com/METRONIQ6/Museora/releases/tag/v1.0.0) (or `releases/Museora-v1.0.0.apk`).
2. Transfer it to your Android phone and tap to install (or run `adb install -r releases/Museora-v1.0.0.apk`).
3. **Offline Mode Built-In:** All 10 museums, 40 artifacts, 20 activities, 50 quizzes, timeline, checklist, and PDF journal export work completely offline.

### Step-by-Step App Operating Guide
1. **Splash & Onboarding:**
   - Launch **Museora** to view the animated entrance logo.
   - Swipe through the 3 onboarding cards (**Discover Cultural Heritage**, **Explore Museums and Artifacts**, **Learn Through Interactive Activities**) and tap **Get Started** (or **Skip**).
2. **Home Tab:**
   - View your personalized greeting, **Learning Progress** bar, **Artifact of the Day**, **Daily Learning Activity**, **Featured Museums**, and **Heritage Categories**.
   - Tap the top search bar to search across museums, artifacts, activities, and timeline eras.
   - Use quick chips to jump directly to **Historical Timeline**, **Heritage Quiz**, **Museum Visit Checklist**, or **Saved Items**.
3. **Explore Tab:**
   - Switch between **Museum Explorer** (10 curated museum profiles) and **Artifact Gallery** (40 artifacts with 10 category filter chips).
   - Tap any museum or artifact to view verified historical background, origin, material, cultural significance, source references, bookmark toggle, or add a study note.
4. **Activities Tab:**
   - Filter by any of the **5 Activity Books** and complete **20 interactive activities** (including identify artifact, match period, MCQ, True/False, fill-in-the-blank, puzzles, timeline order, checklist, observation, and reflection).
   - Tap the lightbulb icon for a **Hint**, submit your answer for immediate feedback and explanations, and earn points.
   - Launch **Heritage Quiz** (50 questions filterable by category and difficulty) or **Historical Timeline** (15 chronological eras).
5. **Journal Tab:**
   - Tap **+ New Note** to record cultural observations, edit or delete entries, and filter by category.
   - Tap **Checklist** to manage your Museum Visit Checklist, or **Bookmarks** to view saved items.
   - Tap the **PDF icon** in the top-right corner to export **My Heritage Journal** and your progress summary as a PDF reference.
6. **Profile Tab:**
   - Edit your explorer display name, toggle **Dark Mode**, **Learning Reminders**, or **Offline Mode**, view **Progress & Achievements** (10 badges), or reset learning progress.

---

## Repository Structure (Separated Frontend & Backend)

```text
Museora/
├── Launch_Museora.bat         # One-click Windows launcher (C++ API + iPhone Preview)
├── PROMPTS.md                 # 18 A-to-Z development prompts in English
├── README.md                  # Complete documentation & operating guide
├── preview/                   # iPhone-framed localhost preview (index.html)
├── frontend/                  # Flutter Android & Web frontend (com.museora.app)
│   ├── android/               # Android Gradle & Manifest
│   ├── assets/                # Bundled offline JSON, custom logo & illustrations
│   ├── lib/                   # Screens, models, providers, repositories, services
│   ├── test/                  # Unit & widget tests
│   └── pubspec.yaml
├── backend/                   # Genuine C++17 REST API backend
│   ├── controllers/           # ApiController.hpp
│   ├── include/               # Database.hpp, JsonHelper.hpp, Logger.hpp
│   ├── routes/                # Routes.hpp (REST API + preview serving)
│   ├── services/              # HeritageService.hpp
│   ├── src/                   # main.cpp, Database.cpp, HeritageService.cpp
│   ├── tests/                 # test_backend.cpp (CTest)
│   └── CMakeLists.txt
├── database/                  # SQLite schema.sql & seed.sql
├── scripts/                   # Windows (.ps1) & Linux (.sh) build/run scripts
├── docs/                      # Architecture, ER diagrams, API, CI & test reports
└── releases/                  # Museora-v1.0.0.apk (also on GitHub Releases)
```

---

## Manual Developer Commands

### Build & Test C++ Backend
```powershell
.\scripts\setup_and_build.ps1
.\scripts\run_backend.ps1
```

### Build & Test Flutter Frontend
```bash
cd frontend
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter build apk --release
```

---

## Documentation & Attribution
- [A-to-Z Development Prompts](PROMPTS.md)
- [System Architecture, ER & Workflow Diagrams](docs/ARCHITECTURE.md)
- [C++ REST API Documentation](docs/API_DOCUMENTATION.md)
- [Installation & User Guide](docs/INSTALLATION_AND_USER_GUIDE.md)
- [Testing & QA Report](docs/TESTING_REPORT.md)

All museum and artifact profiles are curated from established archaeological and museum archives (Government Museum Chennai, Tamil Nadu State Department of Archaeology, Archaeological Survey of India, National Museum New Delhi, Indian Museum Kolkata, Salar Jung Museum, The British Museum, Musée du Louvre, and The Metropolitan Museum of Art). Visual illustrations and icons in `frontend/assets/` are original Museora assets.
