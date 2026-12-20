import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/app_strings.dart';
import '../providers/app_providers.dart';
import '../theme/app_theme.dart';
import '../widgets/museora_widgets.dart';

class ActivitiesScreen extends ConsumerStatefulWidget {
  const ActivitiesScreen({super.key});

  @override
  ConsumerState<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends ConsumerState<ActivitiesScreen> {
  String _selectedBookId = 'all';

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final strings = AppStrings(settings.languageCode);
    final catalogAsync = ref.watch(catalogProvider);
    final progress = ref.watch(progressProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.activityBooks),
        actions: [
          IconButton(
            tooltip: strings.heritageQuiz,
            icon: const Icon(Icons.quiz_outlined),
            onPressed: () => context.push('/quiz'),
          ),
          IconButton(
            tooltip: strings.historicalTimeline,
            icon: const Icon(Icons.timeline),
            onPressed: () => context.push('/timeline'),
          ),
        ],
      ),
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (bundle) {
          final activities = _selectedBookId == 'all'
              ? bundle.activities
              : bundle.activities
                  .where((a) => a.activityBookId == _selectedBookId)
                  .toList();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Quick Cards: Heritage Quiz & Historical Timeline
              Row(
                children: [
                  Expanded(
                    child: Card(
                      color: MuseoraColors.heritageBrown,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => context.push('/quiz'),
                        child: const Padding(
                          padding: EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.quiz,
                                  color: MuseoraColors.antiqueGold),
                              SizedBox(height: 8),
                              Text(
                                'Heritage Quiz',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                '50 curated questions',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Card(
                      color: MuseoraColors.terracotta,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => context.push('/timeline'),
                        child: const Padding(
                          padding: EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.timeline, color: Colors.white),
                              SizedBox(height: 8),
                              Text(
                                'Timeline',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                '15 historical eras',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              SectionHeader(title: strings.activityBooks),
              SizedBox(
                height: 126,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _BookChipCard(
                      title: 'All Activity Books',
                      subtitle: '${bundle.activities.length} interactive tasks',
                      selected: _selectedBookId == 'all',
                      onTap: () => setState(() => _selectedBookId = 'all'),
                    ),
                    ...bundle.activityBooks.map(
                      (book) => _BookChipCard(
                        title: settings.languageCode == 'ta' &&
                                book.titleTa.isNotEmpty
                            ? book.titleTa
                            : book.title,
                        subtitle:
                            '${book.difficulty} • ${book.estimatedMinutes} min',
                        selected: _selectedBookId == book.id,
                        onTap: () => setState(() => _selectedBookId = book.id),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              SectionHeader(
                  title: 'Interactive Activities (${activities.length})'),
              ...activities.map((act) {
                final done = progress.completedActivities.containsKey(act.id);
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: done
                          ? Colors.green.withValues(alpha: 0.16)
                          : MuseoraColors.antiqueGold.withValues(alpha: 0.2),
                      child: Icon(
                        done
                            ? Icons.check_circle
                            : _iconForType(act.activityType),
                        color: done
                            ? Colors.green.shade700
                            : MuseoraColors.heritageBrown,
                      ),
                    ),
                    title: Text(act.title),
                    subtitle: Text(
                      '${_labelForType(act.activityType)} • ${act.difficulty} • +${act.points} pts',
                    ),
                    trailing: const Icon(Icons.play_arrow_rounded),
                    onTap: () => context.push('/activity/${act.id}'),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }

  IconData _iconForType(String type) {
    switch (type) {
      case 'identify_artifact':
        return Icons.image_search_outlined;
      case 'match_period':
        return Icons.compare_arrows;
      case 'true_false':
        return Icons.flaky_outlined;
      case 'fill_blank':
        return Icons.edit_outlined;
      case 'puzzle':
        return Icons.extension_outlined;
      case 'timeline_order':
        return Icons.sort;
      case 'checklist':
        return Icons.checklist;
      case 'observation':
        return Icons.visibility_outlined;
      case 'reflection':
        return Icons.psychology_outlined;
      default:
        return Icons.quiz_outlined;
    }
  }

  String _labelForType(String type) {
    switch (type) {
      case 'identify_artifact':
        return 'Identify Artifact';
      case 'match_period':
        return 'Match Period';
      case 'true_false':
        return 'True / False';
      case 'fill_blank':
        return 'Fill in Blank';
      case 'puzzle':
        return 'Heritage Puzzle';
      case 'timeline_order':
        return 'Timeline Order';
      case 'checklist':
        return 'Checklist';
      case 'observation':
        return 'Observation';
      case 'reflection':
        return 'Reflection';
      default:
        return 'Multiple Choice';
    }
  }
}

class _BookChipCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  const _BookChipCard({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 195,
      margin: const EdgeInsets.only(right: 10),
      child: Card(
        color: selected ? MuseoraColors.heritageBrown : null,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: selected ? Colors.white : null,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: selected ? Colors.white70 : MuseoraColors.terracotta,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
