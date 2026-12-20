# Museora Installation & User Guide

## Installation Guide

### Prerequisites
- Flutter SDK (3.50.x or compatible) & Dart SDK
- Android SDK (API 36) & Java 17
- CMake 3.16+, Ninja, C++17 compiler (g++ / clang++), SQLite3, Standalone Asio

### Quick Setup (Windows)
Run from the `Museora` root:
```powershell
.\scripts\setup_and_build.ps1
```

### Installing the Android APK
Install `releases/Museora-v1.0.0.apk` on an Android device or emulator:
```powershell
adb install -r releases\Museora-v1.0.0.apk
```

### Running the C++ Backend Server
```powershell
.\scripts\run_backend.ps1
```
- On Android Emulator, Museora connects to `http://10.0.2.2:8080` by default.
- On a physical phone over Wi-Fi, open **Profile -> C++ Backend URL** and set `http://<YOUR_PC_IP>:8080`.
- If the backend is offline, Museora automatically uses its bundled dataset and local SQLite storage.

## User Guide
1. **Home**: View Artifact of the Day, featured museums, learning progress, and quick shortcuts.
2. **Explore**: Switch between **Museum Explorer** (10 curated profiles) and **Artifact Gallery** (40 artifacts filterable by 10 categories).
3. **Activities**: Open any of the 5 Activity Books, complete 20 interactive tasks (with hints & explanations), take **Heritage Quizzes**, or browse the **Historical Timeline**.
4. **Journal**: Record observations in **My Heritage Journal**, manage your **Museum Visit Checklist**, view **Bookmarks**, and export your notes as a **PDF reference**.
5. **Profile**: Switch **Light/Dark mode**, toggle **English / Tamil**, configure the C++ backend URL, or reset progress.
