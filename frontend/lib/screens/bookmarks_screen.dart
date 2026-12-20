import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_providers.dart';
import '../theme/app_theme.dart';

class BookmarksScreen extends ConsumerWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarks = ref.watch(bookmarksProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Bookmarks')),
      body: bookmarks.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bookmark_border,
                        size: 56,
                        color:
                            MuseoraColors.heritageBrown.withValues(alpha: 0.4)),
                    const SizedBox(height: 12),
                    const Text(
                      'No bookmarks yet.\nTap the bookmark icon on any museum or artifact to save it here.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: bookmarks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, idx) {
                final bm = bookmarks[idx];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor:
                          MuseoraColors.antiqueGold.withValues(alpha: 0.2),
                      child: Icon(
                        bm.itemType == 'museum'
                            ? Icons.account_balance
                            : Icons.museum_outlined,
                        color: MuseoraColors.heritageBrown,
                      ),
                    ),
                    title: Text(bm.title),
                    subtitle:
                        Text('${bm.itemType.toUpperCase()} • ${bm.subtitle}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => ref
                          .read(bookmarksProvider.notifier)
                          .removeById(bm.id),
                    ),
                    onTap: () {
                      if (bm.itemType == 'museum') {
                        context.push('/museum/${bm.itemId}');
                      } else if (bm.itemType == 'artifact') {
                        context.push('/artifact/${bm.itemId}');
                      } else if (bm.itemType == 'activity') {
                        context.push('/activity/${bm.itemId}');
                      }
                    },
                  ),
                );
              },
            ),
    );
  }
}
