import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../models/models.dart';
import '../repositories/museora_repository.dart';
import '../services/api_service.dart';
import '../services/local_db_service.dart';

String get defaultBackendUrl =>
    kIsWeb ? 'http://127.0.0.1:18080' : 'http://10.0.2.2:8080';

class AppSettingsState {
  final String installationId;
  final String displayName;
  final bool isDarkMode;
  final String languageCode;
  final bool notificationsEnabled;
  final bool offlineMode;
  final String backendUrl;
  final bool onboardingDone;

  const AppSettingsState({
    this.installationId = 'default_local',
    this.displayName = 'Heritage Explorer',
    this.isDarkMode = false,
    this.languageCode = 'en',
    this.notificationsEnabled = true,
    this.offlineMode = false,
    this.backendUrl =
        kIsWeb ? 'http://127.0.0.1:18080' : 'http://10.0.2.2:8080',
    this.onboardingDone = false,
  });

  AppSettingsState copyWith({
    String? installationId,
    String? displayName,
    bool? isDarkMode,
    String? languageCode,
    bool? notificationsEnabled,
    bool? offlineMode,
    String? backendUrl,
    bool? onboardingDone,
  }) =>
      AppSettingsState(
        installationId: installationId ?? this.installationId,
        displayName: displayName ?? this.displayName,
        isDarkMode: isDarkMode ?? this.isDarkMode,
        languageCode: languageCode ?? this.languageCode,
        notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
        offlineMode: offlineMode ?? this.offlineMode,
        backendUrl: backendUrl ?? this.backendUrl,
        onboardingDone: onboardingDone ?? this.onboardingDone,
      );
}

class SettingsNotifier extends StateNotifier<AppSettingsState> {
  SettingsNotifier() : super(const AppSettingsState()) {
    _load();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      var installId = prefs.getString('installation_id');
      if (installId == null || installId.isEmpty) {
        installId =
            'inst_${const Uuid().v4().replaceAll('-', '').substring(0, 12)}';
        await prefs.setString('installation_id', installId);
      }
      state = state.copyWith(
        installationId: installId,
        displayName: prefs.getString('display_name') ?? 'Heritage Explorer',
        isDarkMode: prefs.getBool('is_dark_mode') ?? false,
        languageCode: prefs.getString('language_code') ?? 'en',
        notificationsEnabled: prefs.getBool('notifications_enabled') ?? true,
        offlineMode: prefs.getBool('offline_mode') ?? false,
        backendUrl: prefs.getString('backend_url') ?? defaultBackendUrl,
        onboardingDone: prefs.getBool('onboarding_done') ?? false,
      );
    } catch (_) {}
  }

  Future<void> setDisplayName(String name) async {
    state = state.copyWith(displayName: name);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('display_name', name);
  }

  Future<void> toggleDarkMode(bool value) async {
    state = state.copyWith(isDarkMode: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_dark_mode', value);
  }

  Future<void> setLanguage(String code) async {
    state = state.copyWith(languageCode: code);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language_code', code);
  }

  Future<void> toggleNotifications(bool value) async {
    state = state.copyWith(notificationsEnabled: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications_enabled', value);
  }

  Future<void> toggleOfflineMode(bool value) async {
    state = state.copyWith(offlineMode: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('offline_mode', value);
  }

  Future<void> setBackendUrl(String url) async {
    state = state.copyWith(backendUrl: url);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('backend_url', url);
  }

  Future<void> completeOnboarding() async {
    state = state.copyWith(onboardingDone: true);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_done', true);
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, AppSettingsState>(
  (ref) => SettingsNotifier(),
);

final localDbProvider = Provider<LocalDbService>((ref) => LocalDbService());

final apiServiceProvider = Provider<ApiService>((ref) {
  final settings = ref.watch(settingsProvider);
  return ApiService(
    baseUrl: settings.backendUrl,
    installationId: settings.installationId,
  );
});

final repositoryProvider = Provider<MuseoraRepository>((ref) {
  return MuseoraRepository(
    api: ref.watch(apiServiceProvider),
    localDb: ref.watch(localDbProvider),
  );
});

final catalogProvider = FutureProvider<HeritageBundle>((ref) async {
  final repo = ref.watch(repositoryProvider);
  final settings = ref.watch(settingsProvider);
  return repo.loadCatalog(offlineMode: settings.offlineMode);
});

// Bookmarks State
class BookmarksNotifier extends StateNotifier<List<BookmarkItem>> {
  final MuseoraRepository repo;
  final Ref ref;

  BookmarksNotifier(this.repo, this.ref) : super([]) {
    load();
  }

  Future<void> load() async {
    state = await repo.localDb.getBookmarks();
  }

  bool isBookmarked(String itemType, String itemId) {
    return state.any((b) => b.itemType == itemType && b.itemId == itemId);
  }

  Future<void> toggle({
    required String itemType,
    required String itemId,
    required String title,
    required String subtitle,
  }) async {
    final existing = state.where(
      (b) => b.itemType == itemType && b.itemId == itemId,
    );
    final offline = ref.read(settingsProvider).offlineMode;

    if (existing.isNotEmpty) {
      final id = existing.first.id;
      await repo.localDb.deleteBookmark(id);
      await repo.deleteBookmarkFromBackend(id, offlineMode: offline);
      state = state.where((b) => b.id != id).toList();
    } else {
      final item = BookmarkItem(
        id: 'bm_${itemType}_$itemId',
        itemType: itemType,
        itemId: itemId,
        title: title,
        subtitle: subtitle,
        createdAt: DateTime.now().toIso8601String(),
      );
      await repo.localDb.upsertBookmark(item);
      await repo.syncBookmarkToBackend(item, offlineMode: offline);
      state = [item, ...state];
    }
  }

  Future<void> removeById(String id) async {
    final offline = ref.read(settingsProvider).offlineMode;
    await repo.localDb.deleteBookmark(id);
    await repo.deleteBookmarkFromBackend(id, offlineMode: offline);
    state = state.where((b) => b.id != id).toList();
  }
}

final bookmarksProvider =
    StateNotifierProvider<BookmarksNotifier, List<BookmarkItem>>(
  (ref) => BookmarksNotifier(ref.watch(repositoryProvider), ref),
);

// Journal Notes State
class NotesNotifier extends StateNotifier<List<JournalNote>> {
  final MuseoraRepository repo;
  final Ref ref;

  NotesNotifier(this.repo, this.ref) : super([]) {
    load();
  }

  Future<void> load() async {
    state = await repo.localDb.getNotes();
  }

  Future<void> addNote({
    required String title,
    required String content,
    required String category,
    String museumId = '',
    String artifactId = '',
  }) async {
    final now = DateTime.now().toIso8601String();
    final note = JournalNote(
      id: 'note_${const Uuid().v4().substring(0, 8)}',
      title: title,
      content: content,
      category: category,
      museumId: museumId,
      artifactId: artifactId,
      createdAt: now,
      updatedAt: now,
    );
    await repo.localDb.upsertNote(note);
    await repo.syncNoteToBackend(
      note,
      isNew: true,
      offlineMode: ref.read(settingsProvider).offlineMode,
    );
    state = [note, ...state];
  }

  Future<void> updateNote(
    JournalNote existing, {
    required String title,
    required String content,
    required String category,
  }) async {
    final updated = JournalNote(
      id: existing.id,
      title: title,
      content: content,
      category: category,
      museumId: existing.museumId,
      artifactId: existing.artifactId,
      createdAt: existing.createdAt,
      updatedAt: DateTime.now().toIso8601String(),
    );
    await repo.localDb.upsertNote(updated);
    await repo.syncNoteToBackend(
      updated,
      isNew: false,
      offlineMode: ref.read(settingsProvider).offlineMode,
    );
    state = [
      for (final n in state)
        if (n.id == updated.id) updated else n
    ];
  }

  Future<void> deleteNote(String id) async {
    await repo.localDb.deleteNote(id);
    await repo.deleteNoteFromBackend(
      id,
      offlineMode: ref.read(settingsProvider).offlineMode,
    );
    state = state.where((n) => n.id != id).toList();
  }
}

final notesProvider = StateNotifierProvider<NotesNotifier, List<JournalNote>>(
  (ref) => NotesNotifier(ref.watch(repositoryProvider), ref),
);

// Progress & Quiz Results State
class ProgressState {
  final Map<String, int> completedActivities;
  final List<QuizResultRecord> quizResults;
  final List<VisitChecklistItem> checklist;

  const ProgressState({
    this.completedActivities = const {},
    this.quizResults = const [],
    this.checklist = const [],
  });

  int get totalPoints {
    int sum = 0;
    for (final v in completedActivities.values) {
      sum += v;
    }
    return sum;
  }

  double get averageQuizScore {
    if (quizResults.isEmpty) return 0;
    final total =
        quizResults.fold<double>(0, (prev, el) => prev + el.percentage);
    return total / quizResults.length;
  }
}

class ProgressNotifier extends StateNotifier<ProgressState> {
  final MuseoraRepository repo;
  final Ref ref;

  ProgressNotifier(this.repo, this.ref) : super(const ProgressState()) {
    load();
  }

  Future<void> load() async {
    final acts = await repo.localDb.getCompletedActivities();
    final quizzes = await repo.localDb.getQuizResults();
    var checklist = await repo.localDb.getChecklistItems();
    if (checklist.isEmpty) {
      checklist = [
        const VisitChecklistItem(
          id: 'chk_1',
          museumId: 'mus_chennai',
          museumName: 'Government Museum, Chennai',
          taskTitle: 'Observe the lost-wax Chola Bronze Nataraja halo',
        ),
        const VisitChecklistItem(
          id: 'chk_2',
          museumId: 'mus_keeladi',
          museumName: 'Keeladi Site Museum',
          taskTitle: 'Sketch a Tamil-Brahmi inscribed potsherd',
        ),
        const VisitChecklistItem(
          id: 'chk_3',
          museumId: 'mus_thanjavur',
          museumName: 'Thanjavur Art Gallery',
          taskTitle: 'Compare Pallava and Chola granite iconography',
        ),
      ];
      for (final item in checklist) {
        await repo.localDb.upsertChecklistItem(item);
      }
    }
    state = ProgressState(
      completedActivities: acts,
      quizResults: quizzes,
      checklist: checklist,
    );
  }

  Future<void> completeActivity(
      String activityId, int score, String response) async {
    await repo.localDb.recordActivity(activityId, score, response);
    await repo.syncProgressToBackend(
      activityId,
      score,
      response,
      offlineMode: ref.read(settingsProvider).offlineMode,
    );
    final updated = Map<String, int>.from(state.completedActivities)
      ..[activityId] = score;
    state = ProgressState(
      completedActivities: updated,
      quizResults: state.quizResults,
      checklist: state.checklist,
    );
  }

  Future<void> recordQuizResult({
    required String categoryId,
    required String difficulty,
    required int score,
    required int totalQuestions,
  }) async {
    final pct = totalQuestions > 0 ? (score * 100.0 / totalQuestions) : 0.0;
    final rec = QuizResultRecord(
      id: 'qr_${const Uuid().v4().substring(0, 8)}',
      categoryId: categoryId,
      difficulty: difficulty,
      score: score,
      totalQuestions: totalQuestions,
      percentage: pct,
      completedAt: DateTime.now().toIso8601String(),
    );
    await repo.localDb.insertQuizResult(rec);
    await repo.syncQuizToBackend(
      rec,
      offlineMode: ref.read(settingsProvider).offlineMode,
    );
    state = ProgressState(
      completedActivities: state.completedActivities,
      quizResults: [rec, ...state.quizResults],
      checklist: state.checklist,
    );
  }

  Future<void> addChecklistItem(
      String museumId, String museumName, String taskTitle) async {
    final item = VisitChecklistItem(
      id: 'chk_${const Uuid().v4().substring(0, 8)}',
      museumId: museumId,
      museumName: museumName,
      taskTitle: taskTitle,
    );
    await repo.localDb.upsertChecklistItem(item);
    state = ProgressState(
      completedActivities: state.completedActivities,
      quizResults: state.quizResults,
      checklist: [item, ...state.checklist],
    );
  }

  Future<void> toggleChecklistItem(VisitChecklistItem item,
      {String? observation}) async {
    final updated = VisitChecklistItem(
      id: item.id,
      museumId: item.museumId,
      museumName: item.museumName,
      taskTitle: item.taskTitle,
      observation: observation ?? item.observation,
      completed: observation != null ? item.completed : !item.completed,
    );
    await repo.localDb.upsertChecklistItem(updated);
    state = ProgressState(
      completedActivities: state.completedActivities,
      quizResults: state.quizResults,
      checklist: [
        for (final c in state.checklist)
          if (c.id == updated.id) updated else c
      ],
    );
  }

  Future<void> deleteChecklistItem(String id) async {
    await repo.localDb.deleteChecklistItem(id);
    state = ProgressState(
      completedActivities: state.completedActivities,
      quizResults: state.quizResults,
      checklist: state.checklist.where((c) => c.id != id).toList(),
    );
  }

  Future<void> resetAll() async {
    await repo.localDb.resetProgress();
    if (!ref.read(settingsProvider).offlineMode) {
      try {
        await repo.api.delete('/api/progress');
      } catch (_) {}
    }
    state = ProgressState(
      completedActivities: const {},
      quizResults: const [],
      checklist: state.checklist,
    );
  }
}

final progressProvider = StateNotifierProvider<ProgressNotifier, ProgressState>(
  (ref) => ProgressNotifier(ref.watch(repositoryProvider), ref),
);
