import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_providers.dart';
import '../theme/app_theme.dart';
import '../widgets/museora_widgets.dart';

class MuseumDetailScreen extends ConsumerWidget {
  final String museumId;
  const MuseumDetailScreen({super.key, required this.museumId});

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
        final museum = bundle.museums.firstWhere(
          (m) => m.id == museumId,
          orElse: () => bundle.museums.first,
        );
        final relatedArtifacts =
            bundle.artifacts.where((a) => a.museumId == museum.id).toList();
        final isSaved = bookmarks
            .any((b) => b.itemType == 'museum' && b.itemId == museum.id);

        return Scaffold(
          appBar: AppBar(
            title: Text(lang == 'ta' && museum.nameTa.isNotEmpty
                ? museum.nameTa
                : museum.name),
            actions: [
              IconButton(
                tooltip: isSaved ? 'Remove Bookmark' : 'Bookmark Museum',
                icon: Icon(
                  isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: isSaved ? MuseoraColors.antiqueGold : null,
                ),
                onPressed: () {
                  ref.read(bookmarksProvider.notifier).toggle(
                        itemType: 'museum',
                        itemId: museum.id,
                        title: museum.name,
                        subtitle: museum.location,
                      );
                },
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AssetBannerImage(
                assetPath: museum.imageAsset,
                height: 210,
                borderRadius: BorderRadius.circular(18),
              ),
              const SizedBox(height: 6),
              Text(
                museum.imageAttribution,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: const Icon(Icons.location_on_outlined, size: 16),
                    label: Text(museum.location),
                  ),
                  Chip(
                    avatar: const Icon(Icons.calendar_today, size: 16),
                    label: Text('Est. ${museum.establishedYear}'),
                  ),
                  Chip(
                    avatar: const Icon(Icons.verified_outlined, size: 16),
                    label: Text(museum.notesLabel),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _DetailCard(
                title: 'Historical Background',
                body: museum.historicalBackground,
              ),
              _DetailCard(
                title: 'Important Collections',
                body: museum.importantCollections,
              ),
              _DetailCard(
                title: 'Cultural Significance',
                body: museum.culturalSignificance,
              ),
              _DetailCard(
                title: 'Source References',
                body: museum.sourceReference,
              ),
              const SizedBox(height: 8),
              SectionHeader(
                title: 'Related Artifacts (${relatedArtifacts.length})',
              ),
              ...relatedArtifacts.map(
                (art) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        art.imageAsset,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.museum_outlined),
                      ),
                    ),
                    title: Text(art.title),
                    subtitle: Text(art.historicalPeriod),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/artifact/${art.id}'),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DetailCard extends StatelessWidget {
  final String title;
  final String body;
  const _DetailCard({required this.title, required this.body});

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
            Text(body, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}
