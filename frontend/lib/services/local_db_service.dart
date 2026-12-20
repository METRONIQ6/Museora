import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/models.dart';

class LocalDbService {
  Database? _db;

  Future<Database?> get database async {
    if (_db != null) return _db;
    try {
      final dbPath = await getDatabasesPath();
      final fullPath = p.join(dbPath, 'museora_local.db');
      _db = await openDatabase(
        fullPath,
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE IF NOT EXISTS bookmarks (
              id TEXT PRIMARY KEY,
              item_type TEXT NOT NULL,
              item_id TEXT NOT NULL,
              title TEXT NOT NULL,
              subtitle TEXT NOT NULL DEFAULT '',
              created_at TEXT NOT NULL
            );
          ''');
          await db.execute('''
            CREATE TABLE IF NOT EXISTS personal_notes (
              id TEXT PRIMARY KEY,
              title TEXT NOT NULL,
              content TEXT NOT NULL,
              category TEXT NOT NULL DEFAULT 'General',
              museum_id TEXT NOT NULL DEFAULT '',
              artifact_id TEXT NOT NULL DEFAULT '',
              created_at TEXT NOT NULL,
              updated_at TEXT NOT NULL
            );
          ''');
          await db.execute('''
            CREATE TABLE IF NOT EXISTS user_progress (
              activity_id TEXT PRIMARY KEY,
              score INTEGER NOT NULL DEFAULT 0,
              user_response TEXT NOT NULL DEFAULT '',
              completed_at TEXT NOT NULL
            );
          ''');
          await db.execute('''
            CREATE TABLE IF NOT EXISTS quiz_results (
              id TEXT PRIMARY KEY,
              category_id TEXT NOT NULL,
              difficulty TEXT NOT NULL,
              score INTEGER NOT NULL,
              total_questions INTEGER NOT NULL,
              percentage REAL NOT NULL,
              completed_at TEXT NOT NULL
            );
          ''');
          await db.execute('''
            CREATE TABLE IF NOT EXISTS visit_checklist (
              id TEXT PRIMARY KEY,
              museum_id TEXT NOT NULL,
              museum_name TEXT NOT NULL,
              task_title TEXT NOT NULL,
              observation TEXT NOT NULL DEFAULT '',
              completed INTEGER NOT NULL DEFAULT 0
            );
          ''');
          await db.execute('''
            CREATE TABLE IF NOT EXISTS recent_searches (
              term TEXT PRIMARY KEY,
              searched_at TEXT NOT NULL
            );
          ''');
        },
      );
      return _db;
    } catch (_) {
      return null;
    }
  }

  // Bookmarks
  Future<List<BookmarkItem>> getBookmarks() async {
    final db = await database;
    if (db == null) return [];
    final rows = await db.query('bookmarks', orderBy: 'created_at DESC');
    return rows.map(BookmarkItem.fromJson).toList();
  }

  Future<void> upsertBookmark(BookmarkItem item) async {
    final db = await database;
    if (db == null) return;
    await db.insert('bookmarks', item.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> deleteBookmark(String id) async {
    final db = await database;
    if (db == null) return;
    await db.delete('bookmarks', where: 'id = ?', whereArgs: [id]);
  }

  // Notes
  Future<List<JournalNote>> getNotes() async {
    final db = await database;
    if (db == null) return [];
    final rows = await db.query('personal_notes', orderBy: 'updated_at DESC');
    return rows.map(JournalNote.fromJson).toList();
  }

  Future<void> upsertNote(JournalNote note) async {
    final db = await database;
    if (db == null) return;
    await db.insert('personal_notes', note.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> deleteNote(String id) async {
    final db = await database;
    if (db == null) return;
    await db.delete('personal_notes', where: 'id = ?', whereArgs: [id]);
  }

  // Activity Progress
  Future<Map<String, int>> getCompletedActivities() async {
    final db = await database;
    if (db == null) return {};
    final rows = await db.query('user_progress');
    return {
      for (final r in rows)
        r['activity_id'].toString(): (r['score'] as num?)?.toInt() ?? 10
    };
  }

  Future<void> recordActivity(
      String activityId, int score, String response) async {
    final db = await database;
    if (db == null) return;
    await db.insert(
      'user_progress',
      {
        'activity_id': activityId,
        'score': score,
        'user_response': response,
        'completed_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Quiz Results
  Future<List<QuizResultRecord>> getQuizResults() async {
    final db = await database;
    if (db == null) return [];
    final rows = await db.query('quiz_results', orderBy: 'completed_at DESC');
    return rows.map(QuizResultRecord.fromMap).toList();
  }

  Future<void> insertQuizResult(QuizResultRecord record) async {
    final db = await database;
    if (db == null) return;
    await db.insert('quiz_results', record.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  // Visit Checklist
  Future<List<VisitChecklistItem>> getChecklistItems() async {
    final db = await database;
    if (db == null) return [];
    final rows = await db.query('visit_checklist');
    return rows.map(VisitChecklistItem.fromMap).toList();
  }

  Future<void> upsertChecklistItem(VisitChecklistItem item) async {
    final db = await database;
    if (db == null) return;
    await db.insert('visit_checklist', item.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> deleteChecklistItem(String id) async {
    final db = await database;
    if (db == null) return;
    await db.delete('visit_checklist', where: 'id = ?', whereArgs: [id]);
  }

  // Recent searches
  Future<List<String>> getRecentSearches() async {
    final db = await database;
    if (db == null) return [];
    final rows = await db.query('recent_searches',
        orderBy: 'searched_at DESC', limit: 8);
    return rows.map((e) => e['term'].toString()).toList();
  }

  Future<void> addRecentSearch(String term) async {
    final db = await database;
    if (db == null || term.trim().isEmpty) return;
    await db.insert(
      'recent_searches',
      {
        'term': term.trim(),
        'searched_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> resetProgress() async {
    final db = await database;
    if (db == null) return;
    await db.delete('user_progress');
    await db.delete('quiz_results');
  }
}
