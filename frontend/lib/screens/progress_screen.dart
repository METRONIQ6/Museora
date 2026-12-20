import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/app_providers.dart';
import '../theme/app_theme.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogAsync = ref.watch(catalogProvider);
    final progress = ref.watch(progressProvider);
    final bookmarks = ref.watch(bookmarksProvider);
    final notes = ref.watch(notesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Progress & Achievements')),
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (bundle) {
          final totalActs = bundle.activities.length;
          final doneActs = progress.completedActivities.length;
          final pct = totalActs > 0 ? doneActs / totalActs : 0.0;
          final passedQuizzes =
              progress.quizResults.where((q) => q.percentage >= 60).length;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Overall Activity Completion',
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: pct,
                        minHeight: 10,
                        color: MuseoraColors.antiqueGold,
                      ),
                      const SizedBox(height: 10),
                      Text(
                          '$doneActs of $totalActs activities completed (${(pct * 100).round()}%)'),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _StatTile('Points', '${progress.totalPoints}'),
                          _StatTile(
                              'Quizzes', '${progress.quizResults.length}'),
                          _StatTile('Bookmarks', '${bookmarks.length}'),
                          _StatTile('Notes', '${notes.length}'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Achievement Badges (${bundle.achievements.length})',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 10),
              ...bundle.achievements.map((ach) {
                int current = 0;
                if (ach.requirementType == 'activities_completed') {
                  current = doneActs;
                } else if (ach.requirementType == 'quizzes_passed') {
                  current = passedQuizzes;
                } else if (ach.requirementType == 'bookmarks_saved') {
                  current = bookmarks.length;
                } else if (ach.requirementType == 'notes_created') {
                  current = notes.length;
                }
                final unlocked = current >= ach.requirementCount;

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: unlocked
                          ? MuseoraColors.antiqueGold
                          : Colors.grey.withValues(alpha: 0.2),
                      child: Icon(
                        unlocked ? Icons.emoji_events : Icons.lock_outline,
                        color:
                            unlocked ? MuseoraColors.darkCharcoal : Colors.grey,
                      ),
                    ),
                    title: Text(ach.title),
                    subtitle: Text(
                        '${ach.description}\nProgress: $current / ${ach.requirementCount}'),
                    isThreeLine: true,
                    trailing: Chip(
                      label: Text('+${ach.pointsReward}'),
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  const _StatTile(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: MuseoraColors.terracotta,
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
