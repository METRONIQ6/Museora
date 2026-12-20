import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_providers.dart';
import '../theme/app_theme.dart';

class TimelineScreen extends ConsumerWidget {
  const TimelineScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogAsync = ref.watch(catalogProvider);
    final lang = ref.watch(settingsProvider).languageCode;

    return Scaffold(
      appBar: AppBar(title: const Text('Historical Timeline')),
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (bundle) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: bundle.timeline.length,
            itemBuilder: (context, idx) {
              final entry = bundle.timeline[idx];
              final isLast = idx == bundle.timeline.length - 1;
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: 28,
                      child: Column(
                        children: [
                          Container(
                            width: 14,
                            height: 14,
                            margin: const EdgeInsets.only(top: 16),
                            decoration: const BoxDecoration(
                              color: MuseoraColors.antiqueGold,
                              shape: BoxShape.circle,
                            ),
                          ),
                          if (!isLast)
                            Expanded(
                              child: Container(
                                width: 2,
                                color: MuseoraColors.heritageBrown
                                    .withValues(alpha: 0.35),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Card(
                        margin: const EdgeInsets.only(bottom: 14),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                entry.periodRange,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(color: MuseoraColors.terracotta),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                lang == 'ta' && entry.eraTitleTa.isNotEmpty
                                    ? entry.eraTitleTa
                                    : entry.eraTitle,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                entry.region,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              const SizedBox(height: 8),
                              Text(entry.summary),
                              const SizedBox(height: 8),
                              Text(
                                'Highlights: ${entry.keyHighlights}',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(fontWeight: FontWeight.w600),
                              ),
                              if (entry.relatedMuseumId != null &&
                                  entry.relatedMuseumId!.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton.icon(
                                    icon: const Icon(
                                        Icons.account_balance_outlined,
                                        size: 16),
                                    label: const Text('Explore Museum'),
                                    onPressed: () => context.push(
                                        '/museum/${entry.relatedMuseumId}'),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
