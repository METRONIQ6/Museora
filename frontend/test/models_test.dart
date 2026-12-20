import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:museora/models/models.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Bundled offline JSON meets all minimum content counts', () async {
    final jsonStr =
        await rootBundle.loadString('assets/data/museora_bundle.json');
    final map = jsonDecode(jsonStr) as Map<String, dynamic>;

    final museums = (map['museums'] as List)
        .map((e) => Museum.fromJson(Map<String, dynamic>.from(e)))
        .toList();
    final artifacts = (map['artifacts'] as List)
        .map((e) => CulturalArtifact.fromJson(Map<String, dynamic>.from(e)))
        .toList();
    final categories = (map['categories'] as List)
        .map((e) => HeritageCategory.fromJson(Map<String, dynamic>.from(e)))
        .toList();
    final activities = (map['activities'] as List)
        .map((e) => HeritageActivity.fromJson(Map<String, dynamic>.from(e)))
        .toList();
    final quizzes = (map['quizzes'] as List)
        .map((e) => QuizQuestion.fromJson(Map<String, dynamic>.from(e)))
        .toList();
    final timeline = (map['timeline'] as List)
        .map((e) => TimelineEntry.fromJson(Map<String, dynamic>.from(e)))
        .toList();
    final achievements = (map['achievements'] as List)
        .map((e) => AchievementBadge.fromJson(Map<String, dynamic>.from(e)))
        .toList();

    expect(museums.length, greaterThanOrEqualTo(10));
    expect(artifacts.length, greaterThanOrEqualTo(40));
    expect(categories.length, greaterThanOrEqualTo(10));
    expect(activities.length, greaterThanOrEqualTo(20));
    expect(quizzes.length, greaterThanOrEqualTo(50));
    expect(timeline.length, greaterThanOrEqualTo(15));
    expect(achievements.length, greaterThanOrEqualTo(10));

    for (final q in quizzes) {
      expect(q.options.length, greaterThanOrEqualTo(2));
      expect(q.correctIndex, inInclusiveRange(0, q.options.length - 1));
    }
  });
}
