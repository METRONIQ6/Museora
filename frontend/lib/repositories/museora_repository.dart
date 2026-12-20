import 'dart:convert';
import 'package:flutter/services.dart';

import '../models/models.dart';
import '../services/api_service.dart';
import '../services/local_db_service.dart';

class HeritageBundle {
  final List<HeritageCategory> categories;
  final List<Museum> museums;
  final List<CulturalArtifact> artifacts;
  final List<ActivityBook> activityBooks;
  final List<HeritageActivity> activities;
  final List<QuizQuestion> quizzes;
  final List<TimelineEntry> timeline;
  final List<AchievementBadge> achievements;
  final bool fromBackend;

  const HeritageBundle({
    required this.categories,
    required this.museums,
    required this.artifacts,
    required this.activityBooks,
    required this.activities,
    required this.quizzes,
    required this.timeline,
    required this.achievements,
    required this.fromBackend,
  });
}

class MuseoraRepository {
  final ApiService api;
  final LocalDbService localDb;

  MuseoraRepository({required this.api, required this.localDb});

  Future<HeritageBundle> loadCatalog({bool offlineMode = false}) async {
    if (!offlineMode) {
      final online = await api.checkHealth();
      if (online) {
        try {
          final catsRaw = await api.getList('/api/categories');
          final musRaw = await api.getList('/api/museums');
          final artRaw = await api.getList('/api/artifacts');
          final bookRaw = await api.getList('/api/activity-books');
          final actRaw = await api.getList('/api/activities');
          final quizRaw = await api.getList('/api/quizzes');
          final tlRaw = await api.getList('/api/timeline');
          final achRaw = await api.getList('/api/achievements');

          if (musRaw.isNotEmpty && artRaw.isNotEmpty) {
            return HeritageBundle(
              categories: catsRaw
                  .map((e) =>
                      HeritageCategory.fromJson(Map<String, dynamic>.from(e)))
                  .toList(),
              museums: musRaw
                  .map((e) => Museum.fromJson(Map<String, dynamic>.from(e)))
                  .toList(),
              artifacts: artRaw
                  .map((e) =>
                      CulturalArtifact.fromJson(Map<String, dynamic>.from(e)))
                  .toList(),
              activityBooks: bookRaw
                  .map((e) =>
                      ActivityBook.fromJson(Map<String, dynamic>.from(e)))
                  .toList(),
              activities: actRaw
                  .map((e) =>
                      HeritageActivity.fromJson(Map<String, dynamic>.from(e)))
                  .toList(),
              quizzes: quizRaw
                  .map((e) =>
                      QuizQuestion.fromJson(Map<String, dynamic>.from(e)))
                  .toList(),
              timeline: tlRaw
                  .map((e) =>
                      TimelineEntry.fromJson(Map<String, dynamic>.from(e)))
                  .toList(),
              achievements: achRaw
                  .map((e) =>
                      AchievementBadge.fromJson(Map<String, dynamic>.from(e)))
                  .toList(),
              fromBackend: true,
            );
          }
        } catch (_) {
          // Fall back cleanly to bundled offline JSON
        }
      }
    }

    final jsonStr =
        await rootBundle.loadString('assets/data/museora_bundle.json');
    final map = jsonDecode(jsonStr) as Map<String, dynamic>;

    List<T> parseList<T>(String key, T Function(Map<String, dynamic>) mapper) {
      final list = (map[key] as List<dynamic>?) ?? [];
      return list.map((e) => mapper(Map<String, dynamic>.from(e))).toList();
    }

    return HeritageBundle(
      categories: parseList('categories', HeritageCategory.fromJson),
      museums: parseList('museums', Museum.fromJson),
      artifacts: parseList('artifacts', CulturalArtifact.fromJson),
      activityBooks: parseList('activity_books', ActivityBook.fromJson),
      activities: parseList('activities', HeritageActivity.fromJson),
      quizzes: parseList('quizzes', QuizQuestion.fromJson),
      timeline: parseList('timeline', TimelineEntry.fromJson),
      achievements: parseList('achievements', AchievementBadge.fromJson),
      fromBackend: false,
    );
  }

  Future<void> syncBookmarkToBackend(BookmarkItem item,
      {bool offlineMode = false}) async {
    if (offlineMode) return;
    try {
      await api.post('/api/bookmarks', {
        'id': item.id,
        'item_type': item.itemType,
        'item_id': item.itemId,
        'title': item.title,
        'subtitle': item.subtitle,
      });
    } catch (_) {}
  }

  Future<void> deleteBookmarkFromBackend(String id,
      {bool offlineMode = false}) async {
    if (offlineMode) return;
    try {
      await api.delete('/api/bookmarks/$id');
    } catch (_) {}
  }

  Future<void> syncNoteToBackend(JournalNote note,
      {bool isNew = true, bool offlineMode = false}) async {
    if (offlineMode) return;
    try {
      if (isNew) {
        await api.post('/api/notes', {
          'id': note.id,
          'title': note.title,
          'content': note.content,
          'category': note.category,
          'museum_id': note.museumId,
          'artifact_id': note.artifactId,
        });
      } else {
        await api.put('/api/notes/${note.id}', {
          'title': note.title,
          'content': note.content,
          'category': note.category,
        });
      }
    } catch (_) {}
  }

  Future<void> deleteNoteFromBackend(String id,
      {bool offlineMode = false}) async {
    if (offlineMode) return;
    try {
      await api.delete('/api/notes/$id');
    } catch (_) {}
  }

  Future<void> syncProgressToBackend(
      String activityId, int score, String response,
      {bool offlineMode = false}) async {
    if (offlineMode) return;
    try {
      await api.post('/api/progress', {
        'activity_id': activityId,
        'score': score,
        'user_response': response,
      });
    } catch (_) {}
  }

  Future<void> syncQuizToBackend(QuizResultRecord record,
      {bool offlineMode = false}) async {
    if (offlineMode) return;
    try {
      await api.post('/api/quiz/submit', {
        'category_id': record.categoryId,
        'difficulty': record.difficulty,
        'score': record.score,
        'total_questions': record.totalQuestions,
      });
    } catch (_) {}
  }
}
