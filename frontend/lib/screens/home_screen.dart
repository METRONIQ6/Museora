import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/app_strings.dart';
import '../providers/app_providers.dart';
import '../theme/app_theme.dart';
import '../widgets/museora_widgets.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final strings = AppStrings(settings.languageCode);
    final catalogAsync = ref.watch(catalogProvider);
    final progress = ref.watch(progressProvider);
    final bookmarks = ref.watch(bookmarksProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const MuseoraLogo(size: 32),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    strings.appName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    strings.tagline,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: MuseoraColors.terracotta,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: strings.bookmarks,
            icon: Badge(
              isLabelVisible: bookmarks.isNotEmpty,
              label: Text('${bookmarks.length}'),
              child: const Icon(Icons.bookmarks_outlined),
            ),
            onPressed: () => context.push('/bookmarks'),
          ),
          IconButton(
            tooltip: strings.achievements,
            icon: const Icon(Icons.emoji_events_outlined),
            onPressed: () => context.push('/progress'),
          ),
        ],
      ),
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 48),
                const SizedBox(height: 12),
                Text('Failed to load heritage catalog: $err'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => ref.invalidate(catalogProvider),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
        data: (bundle) {
          final featuredMuseums =
              bundle.museums.where((m) => m.isFeatured).toList();
          final artifactOfDay = bundle.artifacts.firstWhere(
            (a) => a.isArtifactOfDay,
            orElse: () => bundle.artifacts.first,
          );
          final dailyActivity = bundle.activities.firstWhere(
            (a) => !progress.completedActivities.containsKey(a.id),
            orElse: () => bundle.activities.first,
          );
          final totalActs = bundle.activities.length;
          final doneActs = progress.completedActivities.length;
          final pct = totalActs > 0 ? doneActs / totalActs : 0.0;

          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(catalogProvider),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                // Welcome + Source badge
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        strings.welcome(settings.displayName),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Chip(
                      visualDensity: VisualDensity.compact,
                      avatar: Icon(
                        bundle.fromBackend
                            ? Icons.cloud_done
                            : Icons.offline_pin,
                        size: 15,
                        color: bundle.fromBackend
                            ? Colors.green.shade700
                            : MuseoraColors.heritageBrown,
                      ),
                      label: Text(
                        bundle.fromBackend ? 'Live Sync' : 'Offline',
                        style: const TextStyle(fontSize: 11),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Search bar button
                InkWell(
                  onTap: () => context.push('/search'),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardTheme.color,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color:
                            MuseoraColors.heritageBrown.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search,
                            color: MuseoraColors.heritageBrown),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            strings.searchHint,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Quick Navigation Pills (Timeline, Quiz, Checklist, Saved)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _QuickActionChip(
                        icon: Icons.timeline,
                        label: strings.historicalTimeline,
                        onTap: () => context.push('/timeline'),
                      ),
                      _QuickActionChip(
                        icon: Icons.quiz_outlined,
                        label: strings.heritageQuiz,
                        onTap: () => context.push('/quiz'),
                      ),
                      _QuickActionChip(
                        icon: Icons.checklist_rtl,
                        label: strings.visitChecklist,
                        onTap: () => context.push('/checklist'),
                      ),
                      _QuickActionChip(
                        icon: Icons.bookmark_outline,
                        label: strings.savedItems,
                        onTap: () => context.push('/bookmarks'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Learning Progress Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(strings.learningProgress,
                                style: Theme.of(context).textTheme.titleMedium),
                            Text(
                              '$doneActs / $totalActs (${(pct * 100).round()}%)',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(color: MuseoraColors.terracotta),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: pct,
                            minHeight: 8,
                            backgroundColor: MuseoraColors.heritageBrown
                                .withValues(alpha: 0.15),
                            color: MuseoraColors.antiqueGold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                'Points: ${progress.totalPoints} • Quizzes: ${progress.quizResults.length}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            TextButton(
                              onPressed: () => context.push('/progress'),
                              child: Text(strings.achievements),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Artifact of the Day
                SectionHeader(
                  title: strings.artifactOfTheDay,
                  actionLabel: 'View',
                  onAction: () => context.push('/artifact/${artifactOfDay.id}'),
                ),
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => context.push('/artifact/${artifactOfDay.id}'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AssetBannerImage(
                          assetPath: artifactOfDay.imageAsset,
                          height: 165,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                artifactOfDay.title,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${artifactOfDay.historicalPeriod} • ${artifactOfDay.origin}',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(color: MuseoraColors.terracotta),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                artifactOfDay.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // Daily Learning Activity + Continue Learning
                SectionHeader(title: strings.dailyActivity),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: MuseoraColors.antiqueGold
                                  .withValues(alpha: 0.2),
                              child: const Icon(Icons.extension_outlined,
                                  color: MuseoraColors.heritageBrown),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    dailyActivity.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${dailyActivity.difficulty} • +${dailyActivity.points} pts',
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () =>
                                context.push('/activity/${dailyActivity.id}'),
                            child: Text(strings.continueLearning),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // Featured Museums Carousel
                SectionHeader(
                  title: strings.featuredMuseums,
                  actionLabel: 'All (${bundle.museums.length})',
                  onAction: () => context.go('/explore'),
                ),
                SizedBox(
                  height: 220,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: featuredMuseums.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, idx) {
                      final m = featuredMuseums[idx];
                      return SizedBox(
                        width: 230,
                        child: Card(
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => context.push('/museum/${m.id}'),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AssetBannerImage(
                                  assetPath: m.imageAsset,
                                  height: 112,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        m.name,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                                fontWeight: FontWeight.w700),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        m.location,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 18),

                // Cultural Heritage Categories
                SectionHeader(title: strings.heritageCategories),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: bundle.categories.map((cat) {
                    return ActionChip(
                      avatar: Icon(
                        categoryIconFromName(cat.iconName),
                        size: 18,
                        color: MuseoraColors.heritageBrown,
                      ),
                      label: Text(cat.name),
                      onPressed: () =>
                          context.go('/explore?category=${cat.id}'),
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(
        avatar: Icon(icon, size: 17, color: MuseoraColors.terracotta),
        label: Text(label),
        onPressed: onTap,
      ),
    );
  }
}
