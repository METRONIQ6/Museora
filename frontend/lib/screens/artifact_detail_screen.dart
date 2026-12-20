import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_providers.dart';
import '../theme/app_theme.dart';
import '../widgets/museora_widgets.dart';

class ArtifactDetailScreen extends ConsumerWidget {
  final String artifactId;
  const ArtifactDetailScreen({super.key, required this.artifactId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogAsync = ref.watch(catalogProvider);
    final bookmarks = ref.watch(bookmarksProvider);
    final lang = ref.watch(settingsProvider).languageCode;

    return catalogAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Scaffold(
        appBar: AppBar(),
        body: Center(child: Text('Error: $err')),
      ),
      data: (bundle) {
        final artifact = bundle.artifacts.firstWhere(
          (a) => a.id == artifactId,
          orElse: () => bundle.artifacts.first,
        );
        final museum = bundle.museums.firstWhere(
          (m) => m.id == artifact.museumId,
          orElse: () => bundle.museums.first,
        );
        final relatedActs = bundle.activities
            .where((a) => a.artifactId == artifact.id)
            .toList();
        final isSaved = bookmarks.any(
          (b) => b.itemType == 'artifact' && b.itemId == artifact.id,
        );

        return Scaffold(
          appBar: AppBar(
            title: Text(lang == 'ta' && artifact.titleTa.isNotEmpty
                ? artifact.titleTa
                : artifact.title),
            actions: [
              IconButton(
                tooltip: isSaved ? 'Remove Bookmark' : 'Bookmark Artifact',
                icon: Icon(
                  isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: isSaved ? MuseoraColors.antiqueGold : null,
                ),
                onPressed: () {
                  ref.read(bookmarksProvider.notifier).toggle(
                        itemType: 'artifact',
                        itemId: artifact.id,
                        title: artifact.title,
                        subtitle: artifact.historicalPeriod,
                      );
                },
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AssetBannerImage(
                assetPath: artifact.imageAsset,
                height: 215,
                borderRadius: BorderRadius.circular(18),
              ),
              const SizedBox(height: 6),
              Text(
                '${artifact.imageAttribution} • Source: ${artifact.sourceReference}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: const Icon(Icons.history, size: 16),
                    label: Text(artifact.historicalPeriod),
                  ),
                  Chip(
                    avatar: const Icon(Icons.place_outlined, size: 16),
                    label: Text(artifact.origin),
                  ),
                  if (artifact.material.isNotEmpty)
                    Chip(
                      avatar: const Icon(Icons.layers_outlined, size: 16),
                      label: Text(artifact.material),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.account_balance,
                      color: MuseoraColors.heritageBrown),
                  title: Text('Housed at ${museum.name}'),
                  subtitle: Text(museum.location),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/museum/${museum.id}'),
                ),
              ),
              const SizedBox(height: 12),
              _InfoSection('Description', artifact.description),
              _InfoSection(
                  'Cultural Significance', artifact.culturalSignificance),
              _InfoSection('Interesting Facts', artifact.interestingFacts),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.edit_note),
                      label: const Text('Add Journal Note'),
                      onPressed: () {
                        ref.read(notesProvider.notifier).addNote(
                              title: 'Study Note: ${artifact.title}',
                              content:
                                  'Observed ${artifact.title} (${artifact.historicalPeriod}) from ${artifact.origin}.',
                              category: 'Artifact Study',
                              museumId: museum.id,
                              artifactId: artifact.id,
                            );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text(
                                  'Added study note to My Heritage Journal')),
                        );
                      },
                    ),
                  ),
                ],
              ),
              if (relatedActs.isNotEmpty) ...[
                const SizedBox(height: 16),
                SectionHeader(
                    title: 'Related Activities (${relatedActs.length})'),
                ...relatedActs.map(
                  (act) => Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: const Icon(Icons.extension_outlined,
                          color: MuseoraColors.terracotta),
                      title: Text(act.title),
                      subtitle:
                          Text('${act.activityType} • +${act.points} pts'),
                      trailing: const Icon(Icons.play_arrow_rounded),
                      onTap: () => context.push('/activity/${act.id}'),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _InfoSection extends StatelessWidget {
  final String title;
  final String text;
  const _InfoSection(this.title, this.text);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: MuseoraColors.terracotta),
            ),
            const SizedBox(height: 6),
            Text(text, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}
