-- Museora SQLite Database Schema
-- Project ID: 2526J0837
-- Domain: Culture & Heritage - Cultural Museum Activity Book

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS heritage_categories (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    name_ta TEXT NOT NULL DEFAULT '',
    description TEXT NOT NULL,
    icon_name TEXT NOT NULL DEFAULT 'museum',
    color_hex TEXT NOT NULL DEFAULT '#795548',
    display_order INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS museums (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    name_ta TEXT NOT NULL DEFAULT '',
    location TEXT NOT NULL,
    country TEXT NOT NULL,
    region TEXT NOT NULL DEFAULT '',
    established_year TEXT NOT NULL DEFAULT '',
    historical_background TEXT NOT NULL,
    important_collections TEXT NOT NULL,
    cultural_significance TEXT NOT NULL,
    image_asset TEXT NOT NULL DEFAULT '',
    image_attribution TEXT NOT NULL DEFAULT 'Original Museora Cultural Illustration',
    source_reference TEXT NOT NULL,
    is_featured INTEGER NOT NULL DEFAULT 0,
    is_verified INTEGER NOT NULL DEFAULT 1,
    notes_label TEXT NOT NULL DEFAULT 'Curated Educational Profile'
);

CREATE TABLE IF NOT EXISTS cultural_artifacts (
    id TEXT PRIMARY KEY,
    museum_id TEXT NOT NULL,
    category_id TEXT NOT NULL,
    title TEXT NOT NULL,
    title_ta TEXT NOT NULL DEFAULT '',
    historical_period TEXT NOT NULL,
    origin TEXT NOT NULL,
    material TEXT NOT NULL DEFAULT '',
    description TEXT NOT NULL,
    cultural_significance TEXT NOT NULL,
    interesting_facts TEXT NOT NULL,
    image_asset TEXT NOT NULL DEFAULT '',
    image_attribution TEXT NOT NULL DEFAULT 'Original Museora Cultural Illustration',
    source_reference TEXT NOT NULL DEFAULT '',
    is_artifact_of_day INTEGER NOT NULL DEFAULT 0,
    FOREIGN KEY (museum_id) REFERENCES museums(id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES heritage_categories(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS activity_books (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    title_ta TEXT NOT NULL DEFAULT '',
    subtitle TEXT NOT NULL DEFAULT '',
    description TEXT NOT NULL,
    category_id TEXT NOT NULL,
    difficulty TEXT NOT NULL DEFAULT 'Beginner',
    estimated_minutes INTEGER NOT NULL DEFAULT 15,
    cover_color TEXT NOT NULL DEFAULT '#795548',
    FOREIGN KEY (category_id) REFERENCES heritage_categories(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS activities (
    id TEXT PRIMARY KEY,
    activity_book_id TEXT NOT NULL,
    artifact_id TEXT,
    category_id TEXT NOT NULL,
    activity_type TEXT NOT NULL, -- identify_artifact, match_period, mcq, true_false, fill_blank, puzzle, timeline_order, checklist, observation, reflection
    title TEXT NOT NULL,
    prompt TEXT NOT NULL,
    options_json TEXT NOT NULL DEFAULT '[]',
    correct_answer TEXT NOT NULL,
    hint TEXT NOT NULL DEFAULT '',
    explanation TEXT NOT NULL,
    points INTEGER NOT NULL DEFAULT 10,
    difficulty TEXT NOT NULL DEFAULT 'Beginner',
    FOREIGN KEY (activity_book_id) REFERENCES activity_books(id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES heritage_categories(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS quiz_questions (
    id TEXT PRIMARY KEY,
    category_id TEXT NOT NULL,
    difficulty TEXT NOT NULL DEFAULT 'Beginner', -- Beginner, Intermediate, Advanced
    question TEXT NOT NULL,
    options_json TEXT NOT NULL,
    correct_index INTEGER NOT NULL,
    explanation TEXT NOT NULL,
    source_reference TEXT NOT NULL DEFAULT '',
    FOREIGN KEY (category_id) REFERENCES heritage_categories(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS timeline_entries (
    id TEXT PRIMARY KEY,
    era_title TEXT NOT NULL,
    era_title_ta TEXT NOT NULL DEFAULT '',
    period_range TEXT NOT NULL,
    sort_year INTEGER NOT NULL,
    region TEXT NOT NULL,
    summary TEXT NOT NULL,
    key_highlights TEXT NOT NULL,
    related_museum_id TEXT,
    category_id TEXT
);

CREATE TABLE IF NOT EXISTS achievements (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    icon_name TEXT NOT NULL,
    requirement_type TEXT NOT NULL, -- activities_completed, quizzes_passed, museums_explored, artifacts_discovered, notes_created, bookmarks_saved
    requirement_count INTEGER NOT NULL DEFAULT 1,
    points_reward INTEGER NOT NULL DEFAULT 50
);

-- User / Installation-isolated tables
CREATE TABLE IF NOT EXISTS quiz_results (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    installation_id TEXT NOT NULL,
    category_id TEXT NOT NULL,
    difficulty TEXT NOT NULL,
    score INTEGER NOT NULL,
    total_questions INTEGER NOT NULL,
    percentage REAL NOT NULL,
    completed_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS bookmarks (
    id TEXT PRIMARY KEY,
    installation_id TEXT NOT NULL,
    item_type TEXT NOT NULL, -- museum, artifact, category, activity
    item_id TEXT NOT NULL,
    title TEXT NOT NULL,
    subtitle TEXT NOT NULL DEFAULT '',
    created_at TEXT NOT NULL DEFAULT (datetime('now')),
    UNIQUE(installation_id, item_type, item_id)
);

CREATE TABLE IF NOT EXISTS personal_notes (
    id TEXT PRIMARY KEY,
    installation_id TEXT NOT NULL,
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    category TEXT NOT NULL DEFAULT 'General',
    museum_id TEXT DEFAULT '',
    artifact_id TEXT DEFAULT '',
    created_at TEXT NOT NULL DEFAULT (datetime('now')),
    updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS user_progress (
    id TEXT PRIMARY KEY,
    installation_id TEXT NOT NULL,
    activity_id TEXT NOT NULL,
    completed INTEGER NOT NULL DEFAULT 1,
    score INTEGER NOT NULL DEFAULT 0,
    user_response TEXT NOT NULL DEFAULT '',
    completed_at TEXT NOT NULL DEFAULT (datetime('now')),
    UNIQUE(installation_id, activity_id)
);

CREATE TABLE IF NOT EXISTS app_settings (
    installation_id TEXT PRIMARY KEY,
    display_name TEXT NOT NULL DEFAULT 'Heritage Explorer',
    theme_mode TEXT NOT NULL DEFAULT 'light',
    language_code TEXT NOT NULL DEFAULT 'en',
    notifications_enabled INTEGER NOT NULL DEFAULT 1,
    offline_mode INTEGER NOT NULL DEFAULT 0,
    backend_url TEXT NOT NULL DEFAULT 'http://10.0.2.2:8080',
    updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE INDEX IF NOT EXISTS idx_artifacts_museum ON cultural_artifacts(museum_id);
CREATE INDEX IF NOT EXISTS idx_artifacts_category ON cultural_artifacts(category_id);
CREATE INDEX IF NOT EXISTS idx_activities_book ON activities(activity_book_id);
CREATE INDEX IF NOT EXISTS idx_quiz_category ON quiz_questions(category_id);
CREATE INDEX IF NOT EXISTS idx_bookmarks_install ON bookmarks(installation_id);
CREATE INDEX IF NOT EXISTS idx_notes_install ON personal_notes(installation_id);
CREATE INDEX IF NOT EXISTS idx_progress_install ON user_progress(installation_id);
CREATE INDEX IF NOT EXISTS idx_quiz_results_install ON quiz_results(installation_id);
