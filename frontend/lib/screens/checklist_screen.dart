import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/models.dart';
import '../providers/app_providers.dart';
import '../theme/app_theme.dart';

class ChecklistScreen extends ConsumerWidget {
  const ChecklistScreen({super.key});

  void _showAddDialog(
      BuildContext context, WidgetRef ref, List<Museum> museums) {
    final taskCtrl = TextEditingController();
    String selectedMuseumId =
        museums.isNotEmpty ? museums.first.id : 'mus_chennai';
    String selectedMuseumName =
        museums.isNotEmpty ? museums.first.name : 'Government Museum, Chennai';

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Visit Checklist Item'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (museums.isNotEmpty)
              DropdownButtonFormField<String>(
                value: selectedMuseumId,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Museum'),
                items: museums
                    .map((m) => DropdownMenuItem(
                          value: m.id,
                          child: Text(m.name, overflow: TextOverflow.ellipsis),
                        ))
                    .toList(),
                onChanged: (v) {
                  if (v == null) return;
                  selectedMuseumId = v;
                  selectedMuseumName =
                      museums.firstWhere((m) => m.id == v).name;
                },
              ),
            const SizedBox(height: 10),
            TextField(
              controller: taskCtrl,
              decoration: const InputDecoration(
                labelText: 'Activity / Observation Task',
                hintText: 'e.g. Inspect Chola bronze inscriptions',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (taskCtrl.text.trim().isEmpty) return;
              await ref.read(progressProvider.notifier).addChecklistItem(
                    selectedMuseumId,
                    selectedMuseumName,
                    taskCtrl.text.trim(),
                  );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showObservationDialog(
      BuildContext context, WidgetRef ref, VisitChecklistItem item) {
    final obsCtrl = TextEditingController(text: item.observation);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Record Observation'),
        content: TextField(
          controller: obsCtrl,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Your Museum Observation',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await ref.read(progressProvider.notifier).toggleChecklistItem(
                    item,
                    observation: obsCtrl.text.trim(),
                  );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider);
    final museums = ref.watch(catalogProvider).valueOrNull?.museums ?? [];
    final items = progress.checklist;
    final doneCount = items.where((i) => i.completed).length;
    final pct = items.isEmpty ? 0.0 : doneCount / items.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Museum Visit Checklist')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context, ref, museums),
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Visit Completion',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(
                          '$doneCount / ${items.length} (${(pct * 100).round()}%)'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: pct,
                    minHeight: 8,
                    color: MuseoraColors.antiqueGold,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...items.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Column(
                children: [
                  CheckboxListTile(
                    value: item.completed,
                    title: Text(
                      item.taskTitle,
                      style: TextStyle(
                        decoration:
                            item.completed ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    subtitle: Text(item.museumName),
                    onChanged: (_) => ref
                        .read(progressProvider.notifier)
                        .toggleChecklistItem(item),
                  ),
                  if (item.observation.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Observation: ${item.observation}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        icon: const Icon(Icons.edit_note, size: 18),
                        label: const Text('Observation'),
                        onPressed: () =>
                            _showObservationDialog(context, ref, item),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, size: 20),
                        onPressed: () => ref
                            .read(progressProvider.notifier)
                            .deleteChecklistItem(item.id),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
