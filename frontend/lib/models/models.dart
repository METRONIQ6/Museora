import 'dart:convert';

class HeritageCategory {
  final String id;
  final String name;
  final String nameTa;
  final String description;
  final String iconName;
  final String colorHex;
  final int displayOrder;

  const HeritageCategory({
    required this.id,
    required this.name,
    required this.nameTa,
    required this.description,
    required this.iconName,
    required this.colorHex,
    required this.displayOrder,
  });

  factory HeritageCategory.fromJson(Map<String, dynamic> json) =>
      HeritageCategory(
        id: json['id']?.toString() ?? '',
        name: json['name']?.toString() ?? '',
        nameTa: json['name_ta']?.toString() ?? '',
        description: json['description']?.toString() ?? '',
        iconName: json['icon_name']?.toString() ?? 'museum',
        colorHex: json['color_hex']?.toString() ?? '#795548',
        displayOrder: (json['display_order'] as num?)?.toInt() ?? 0,
      );
}

class Museum {
  final String id;
  final String name;
  final String nameTa;
  final String location;
  final String country;
  final String region;
  final String establishedYear;
  final String historicalBackground;
  final String importantCollections;
  final String culturalSignificance;
  final String imageAsset;
  final String imageAttribution;
  final String sourceReference;
  final bool isFeatured;
  final bool isVerified;
  final String notesLabel;

  const Museum({
    required this.id,
    required this.name,
    required this.nameTa,
    required this.location,
    required this.country,
    required this.region,
    required this.establishedYear,
    required this.historicalBackground,
    required this.importantCollections,
    required this.culturalSignificance,
    required this.imageAsset,
    required this.imageAttribution,
    required this.sourceReference,
    required this.isFeatured,
    required this.isVerified,
    required this.notesLabel,
  });

  factory Museum.fromJson(Map<String, dynamic> json) => Museum(
        id: json['id']?.toString() ?? '',
        name: json['name']?.toString() ?? '',
        nameTa: json['name_ta']?.toString() ?? '',
        location: json['location']?.toString() ?? '',
        country: json['country']?.toString() ?? '',
        region: json['region']?.toString() ?? '',
        establishedYear: json['established_year']?.toString() ?? '',
        historicalBackground: json['historical_background']?.toString() ?? '',
        importantCollections: json['important_collections']?.toString() ?? '',
        culturalSignificance: json['cultural_significance']?.toString() ?? '',
        imageAsset: json['image_asset']?.toString() ?? '',
        imageAttribution: json['image_attribution']?.toString() ?? '',
        sourceReference: json['source_reference']?.toString() ?? '',
        isFeatured: (json['is_featured'] == 1 || json['is_featured'] == true),
        isVerified: (json['is_verified'] == 1 || json['is_verified'] == true),
        notesLabel: json['notes_label']?.toString() ?? 'Curated Profile',
      );
}

class CulturalArtifact {
  final String id;
  final String museumId;
  final String categoryId;
  final String title;
  final String titleTa;
  final String historicalPeriod;
  final String origin;
  final String material;
  final String description;
  final String culturalSignificance;
  final String interestingFacts;
  final String imageAsset;
  final String imageAttribution;
  final String sourceReference;
  final bool isArtifactOfDay;

  const CulturalArtifact({
    required this.id,
    required this.museumId,
    required this.categoryId,
    required this.title,
    required this.titleTa,
    required this.historicalPeriod,
    required this.origin,
    required this.material,
    required this.description,
    required this.culturalSignificance,
    required this.interestingFacts,
    required this.imageAsset,
    required this.imageAttribution,
    required this.sourceReference,
    required this.isArtifactOfDay,
  });

  factory CulturalArtifact.fromJson(Map<String, dynamic> json) =>
      CulturalArtifact(
        id: json['id']?.toString() ?? '',
        museumId: json['museum_id']?.toString() ?? '',
        categoryId: json['category_id']?.toString() ?? '',
        title: json['title']?.toString() ?? '',
        titleTa: json['title_ta']?.toString() ?? '',
        historicalPeriod: json['historical_period']?.toString() ?? '',
        origin: json['origin']?.toString() ?? '',
        material: json['material']?.toString() ?? '',
        description: json['description']?.toString() ?? '',
        culturalSignificance: json['cultural_significance']?.toString() ?? '',
        interestingFacts: json['interesting_facts']?.toString() ?? '',
        imageAsset: json['image_asset']?.toString() ?? '',
        imageAttribution: json['image_attribution']?.toString() ?? '',
        sourceReference: json['source_reference']?.toString() ?? '',
        isArtifactOfDay: (json['is_artifact_of_day'] == 1 ||
            json['is_artifact_of_day'] == true),
      );
}

class ActivityBook {
  final String id;
  final String title;
  final String titleTa;
  final String subtitle;
  final String description;
  final String categoryId;
  final String difficulty;
  final int estimatedMinutes;
  final String coverColor;

  const ActivityBook({
    required this.id,
    required this.title,
    required this.titleTa,
    required this.subtitle,
    required this.description,
    required this.categoryId,
    required this.difficulty,
    required this.estimatedMinutes,
    required this.coverColor,
  });

  factory ActivityBook.fromJson(Map<String, dynamic> json) => ActivityBook(
        id: json['id']?.toString() ?? '',
        title: json['title']?.toString() ?? '',
        titleTa: json['title_ta']?.toString() ?? '',
        subtitle: json['subtitle']?.toString() ?? '',
        description: json['description']?.toString() ?? '',
        categoryId: json['category_id']?.toString() ?? '',
        difficulty: json['difficulty']?.toString() ?? 'Beginner',
        estimatedMinutes: (json['estimated_minutes'] as num?)?.toInt() ?? 15,
        coverColor: json['cover_color']?.toString() ?? '#795548',
      );
}

class HeritageActivity {
  final String id;
  final String activityBookId;
  final String? artifactId;
  final String categoryId;
  final String activityType;
  final String title;
  final String prompt;
  final List<String> options;
  final String correctAnswer;
  final String hint;
  final String explanation;
  final int points;
  final String difficulty;

  const HeritageActivity({
    required this.id,
    required this.activityBookId,
    this.artifactId,
    required this.categoryId,
    required this.activityType,
    required this.title,
    required this.prompt,
    required this.options,
    required this.correctAnswer,
    required this.hint,
    required this.explanation,
    required this.points,
    required this.difficulty,
  });

  factory HeritageActivity.fromJson(Map<String, dynamic> json) {
    final rawOpts = json['options_json'];
    List<String> parsed = [];
    if (rawOpts is String && rawOpts.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawOpts);
        if (decoded is List) {
          parsed = decoded.map((e) => e.toString()).toList();
        }
      } catch (_) {}
    } else if (rawOpts is List) {
      parsed = rawOpts.map((e) => e.toString()).toList();
    }
    return HeritageActivity(
      id: json['id']?.toString() ?? '',
      activityBookId: json['activity_book_id']?.toString() ?? '',
      artifactId: json['artifact_id']?.toString(),
      categoryId: json['category_id']?.toString() ?? '',
      activityType: json['activity_type']?.toString() ?? 'mcq',
      title: json['title']?.toString() ?? '',
      prompt: json['prompt']?.toString() ?? '',
      options: parsed,
      correctAnswer: json['correct_answer']?.toString() ?? '',
      hint: json['hint']?.toString() ?? '',
      explanation: json['explanation']?.toString() ?? '',
      points: (json['points'] as num?)?.toInt() ?? 10,
      difficulty: json['difficulty']?.toString() ?? 'Beginner',
    );
  }
}

class QuizQuestion {
  final String id;
  final String categoryId;
  final String difficulty;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String sourceReference;

  const QuizQuestion({
    required this.id,
    required this.categoryId,
    required this.difficulty,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.sourceReference,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    final rawOpts = json['options_json'];
    List<String> parsed = [];
    if (rawOpts is String && rawOpts.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawOpts);
        if (decoded is List) {
          parsed = decoded.map((e) => e.toString()).toList();
        }
      } catch (_) {}
    }
    return QuizQuestion(
      id: json['id']?.toString() ?? '',
      categoryId: json['category_id']?.toString() ?? '',
      difficulty: json['difficulty']?.toString() ?? 'Beginner',
      question: json['question']?.toString() ?? '',
      options: parsed,
      correctIndex: (json['correct_index'] as num?)?.toInt() ?? 0,
      explanation: json['explanation']?.toString() ?? '',
      sourceReference: json['source_reference']?.toString() ?? '',
    );
  }
}

class TimelineEntry {
  final String id;
  final String eraTitle;
  final String eraTitleTa;
  final String periodRange;
  final int sortYear;
  final String region;
  final String summary;
  final String keyHighlights;
  final String? relatedMuseumId;
  final String? categoryId;

  const TimelineEntry({
    required this.id,
    required this.eraTitle,
    required this.eraTitleTa,
    required this.periodRange,
    required this.sortYear,
    required this.region,
    required this.summary,
    required this.keyHighlights,
    this.relatedMuseumId,
    this.categoryId,
  });

  factory TimelineEntry.fromJson(Map<String, dynamic> json) => TimelineEntry(
        id: json['id']?.toString() ?? '',
        eraTitle: json['era_title']?.toString() ?? '',
        eraTitleTa: json['era_title_ta']?.toString() ?? '',
        periodRange: json['period_range']?.toString() ?? '',
        sortYear: (json['sort_year'] as num?)?.toInt() ?? 0,
        region: json['region']?.toString() ?? '',
        summary: json['summary']?.toString() ?? '',
        keyHighlights: json['key_highlights']?.toString() ?? '',
        relatedMuseumId: json['related_museum_id']?.toString(),
        categoryId: json['category_id']?.toString(),
      );
}

class AchievementBadge {
  final String id;
  final String title;
  final String description;
  final String iconName;
  final String requirementType;
  final int requirementCount;
  final int pointsReward;
  final int currentCount;
  final bool unlocked;

  const AchievementBadge({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.requirementType,
    required this.requirementCount,
    required this.pointsReward,
    this.currentCount = 0,
    this.unlocked = false,
  });

  factory AchievementBadge.fromJson(Map<String, dynamic> json) =>
      AchievementBadge(
        id: json['id']?.toString() ?? '',
        title: json['title']?.toString() ?? '',
        description: json['description']?.toString() ?? '',
        iconName: json['icon_name']?.toString() ?? 'emoji_events',
        requirementType: json['requirement_type']?.toString() ?? '',
        requirementCount: (json['requirement_count'] as num?)?.toInt() ?? 1,
        pointsReward: (json['points_reward'] as num?)?.toInt() ?? 50,
        currentCount: (json['current_count'] as num?)?.toInt() ?? 0,
        unlocked: json['unlocked'] == true || json['unlocked'] == 1,
      );
}

class BookmarkItem {
  final String id;
  final String itemType; // museum, artifact, category, activity
  final String itemId;
  final String title;
  final String subtitle;
  final String createdAt;

  const BookmarkItem({
    required this.id,
    required this.itemType,
    required this.itemId,
    required this.title,
    required this.subtitle,
    required this.createdAt,
  });

  factory BookmarkItem.fromJson(Map<String, dynamic> json) => BookmarkItem(
        id: json['id']?.toString() ?? '',
        itemType: json['item_type']?.toString() ?? 'artifact',
        itemId: json['item_id']?.toString() ?? '',
        title: json['title']?.toString() ?? '',
        subtitle: json['subtitle']?.toString() ?? '',
        createdAt: json['created_at']?.toString() ?? '',
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'item_type': itemType,
        'item_id': itemId,
        'title': title,
        'subtitle': subtitle,
        'created_at': createdAt,
      };
}

class JournalNote {
  final String id;
  final String title;
  final String content;
  final String category;
  final String museumId;
  final String artifactId;
  final String createdAt;
  final String updatedAt;

  const JournalNote({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    this.museumId = '',
    this.artifactId = '',
    required this.createdAt,
    required this.updatedAt,
  });

  factory JournalNote.fromJson(Map<String, dynamic> json) => JournalNote(
        id: json['id']?.toString() ?? '',
        title: json['title']?.toString() ?? '',
        content: json['content']?.toString() ?? '',
        category: json['category']?.toString() ?? 'General',
        museumId: json['museum_id']?.toString() ?? '',
        artifactId: json['artifact_id']?.toString() ?? '',
        createdAt: json['created_at']?.toString() ?? '',
        updatedAt: json['updated_at']?.toString() ?? '',
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'content': content,
        'category': category,
        'museum_id': museumId,
        'artifact_id': artifactId,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

class VisitChecklistItem {
  final String id;
  final String museumId;
  final String museumName;
  final String taskTitle;
  final String observation;
  final bool completed;

  const VisitChecklistItem({
    required this.id,
    required this.museumId,
    required this.museumName,
    required this.taskTitle,
    this.observation = '',
    this.completed = false,
  });

  factory VisitChecklistItem.fromMap(Map<String, dynamic> map) =>
      VisitChecklistItem(
        id: map['id']?.toString() ?? '',
        museumId: map['museum_id']?.toString() ?? '',
        museumName: map['museum_name']?.toString() ?? '',
        taskTitle: map['task_title']?.toString() ?? '',
        observation: map['observation']?.toString() ?? '',
        completed: map['completed'] == 1 || map['completed'] == true,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'museum_id': museumId,
        'museum_name': museumName,
        'task_title': taskTitle,
        'observation': observation,
        'completed': completed ? 1 : 0,
      };
}

class QuizResultRecord {
  final String id;
  final String categoryId;
  final String difficulty;
  final int score;
  final int totalQuestions;
  final double percentage;
  final String completedAt;

  const QuizResultRecord({
    required this.id,
    required this.categoryId,
    required this.difficulty,
    required this.score,
    required this.totalQuestions,
    required this.percentage,
    required this.completedAt,
  });

  factory QuizResultRecord.fromMap(Map<String, dynamic> map) =>
      QuizResultRecord(
        id: map['id']?.toString() ?? '',
        categoryId: map['category_id']?.toString() ?? 'all',
        difficulty: map['difficulty']?.toString() ?? 'Beginner',
        score: (map['score'] as num?)?.toInt() ?? 0,
        totalQuestions: (map['total_questions'] as num?)?.toInt() ?? 0,
        percentage: (map['percentage'] as num?)?.toDouble() ?? 0.0,
        completedAt: map['completed_at']?.toString() ?? '',
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'category_id': categoryId,
        'difficulty': difficulty,
        'score': score,
        'total_questions': totalQuestions,
        'percentage': percentage,
        'completed_at': completedAt,
      };
}
