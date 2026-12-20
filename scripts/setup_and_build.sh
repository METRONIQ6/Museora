#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "=== 1. Initializing SQLite Database ==="
DB_PATH="$ROOT_DIR/database/museora.db"
if [ ! -f "$DB_PATH" ]; then
  sqlite3 "$DB_PATH" < "$ROOT_DIR/database/schema.sql"
  sqlite3 "$DB_PATH" < "$ROOT_DIR/database/seed.sql"
fi

echo "=== 2. Building & Testing C++ Backend ==="
cmake -S "$ROOT_DIR/backend" -B "$ROOT_DIR/backend/build" -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build "$ROOT_DIR/backend/build" -j 4
ctest --test-dir "$ROOT_DIR/backend/build" --output-on-failure

echo "=== 3. Testing & Building Flutter Android APK ==="
cd "$ROOT_DIR/frontend"
flutter pub get
flutter test
flutter build apk --release

cp "$ROOT_DIR/frontend/build/app/outputs/flutter-apk/app-release.apk" "$ROOT_DIR/releases/Museora-v1.0.0.apk"
echo "Done! Release APK ready at $ROOT_DIR/releases/Museora-v1.0.0.apk"
