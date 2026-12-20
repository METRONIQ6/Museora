# Museora Windows One-Command Setup, Test & Release Build
$ErrorActionPreference = "Stop"

$Root = Split-Path -Parent $PSScriptRoot
$env:Path = "C:\src\flutter\bin;C:\Users\balag\AppData\Local\Android\Sdk\cmake\3.22.1\bin;C:\msys64\ucrt64\bin;$env:Path"

Write-Host "=== 1. Initializing SQLite Database ===" -ForegroundColor Cyan
$DbPath = Join-Path $Root "database\museora.db"
if (-not (Test-Path $DbPath)) {
    Get-Content (Join-Path $Root "database\schema.sql") -Raw | sqlite3 $DbPath
    Get-Content (Join-Path $Root "database\seed.sql") -Raw | sqlite3 $DbPath
}

Write-Host "=== 2. Building & Testing C++ Backend ===" -ForegroundColor Cyan
$Backend = Join-Path $Root "backend"
$Build = Join-Path $Backend "build"
cmake -S $Backend -B $Build -G Ninja -DCMAKE_CXX_COMPILER=C:/msys64/ucrt64/bin/g++.exe -DCMAKE_BUILD_TYPE=Release
cmake --build $Build -j 4
ctest --test-dir $Build --output-on-failure

Write-Host "=== 3. Testing & Building Flutter Android APK ===" -ForegroundColor Cyan
$Frontend = Join-Path $Root "frontend"
Push-Location $Frontend
flutter pub get
flutter test
flutter build apk --release
Pop-Location

$ReleaseApk = Join-Path $Root "releases\Museora-v1.0.0.apk"
Copy-Item -Path (Join-Path $Frontend "build\app\outputs\flutter-apk\app-release.apk") -Destination $ReleaseApk -Force
Write-Host "Done! Release APK ready at $ReleaseApk" -ForegroundColor Green
