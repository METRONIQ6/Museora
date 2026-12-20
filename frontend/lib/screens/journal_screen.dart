import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/app_strings.dart';
import '../models/models.dart';
import '../providers/app_providers.dart';
import '../services/pdf_export_service.dart';
import '../theme/app_theme.dart';

class JournalScreen extends ConsumerStatefulWidget {
  const JournalScreen({super.key});

  @override
  ConsumerState<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends ConsumerState<JournalScreen> {
  String _selectedCategory = 'All';

  static const _categories = [
    'All',
    'General',
    'Museum Visit',
    'Artifact Study',
    'Tamil Heritage',
    'Reflection',
  ];

  void _openNoteEditor({JournalNote? existing}) {
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final contentCtrl = TextEditingController(text: existing?.content ?? '');
    String cat = existing?.category ?? 'General';
    if (!_categories.contains(cat)) cat = 'General';

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: StatefulBuilder(
            builder: (ctx, setModalState) => Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  existing == null ? 'New Heritage Note' : 'Edit Heritage Note',
                  style: Theme.of(ctx).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: cat,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: _categories
                      .where((c) => c != 'All')
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setModalState(() => cat = v ?? 'General'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: contentCtrl,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Observations & Cultural Notes',
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: () async {
                    final t = titleCtrl.text.trim();
                    final c = contentCtrl.text.trim();
                    if (t.isEmpty || c.isEmpty) return;
                    if (existing == null) {
                      await ref.read(notesProvider.notifier).addNote(
                            title: t,
                            content: c,
                            category: cat,
                          );
                    } else {
                      await ref.read(notesProvider.notifier).updateNote(
                            existing,
                            title: t,
                            content: c,
                            category: cat,
                          );
                    }
                    if (ctx.mounted) Navigator.pop(ctx);
                  },
                  child: Text(existing == null ? 'Save Entry' : 'Update Entry'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final strings = AppStrings(settings.languageCode);
    final notes = ref.watch(notesProvider);
    final progress = ref.watch(progressProvider);
    final catalog = ref.watch(catalogProvider).valueOrNull;

    final filtered = _selectedCategory == 'All'
        ? notes
        : notes.where((n) => n.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.heritageJournal),
        actions: [
          IconButton(
            tooltip: strings.visitChecklist,
            icon: const Icon(Icons.checklist_rtl),
            onPressed: () => context.push('/checklist'),
          ),
          IconButton(
            tooltip: strings.exportPdf,
            icon: const Icon(Icons.picture_as_pdf_outlined),
            onPressed: () async {
              await PdfExportService.exportHeritageJournal(
                explorerName: settings.displayName,
                notes: notes,
                completedActivities: progress.completedActivities.length,
                totalActivities: catalog?.activities.length ?? 20,
                quizzesTaken: progress.quizResults.length,
                avgQuizScore: progress.averageQuizScore,
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openNoteEditor(),
        icon: const Icon(Icons.add),
        label: const Text('New Note'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 4),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.checklist_rtl, size: 18),
                    label: const Text(
                      'Checklist',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onPressed: () => context.push('/checklist'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.bookmarks_outlined, size: 18),
                    label: Text(
                      strings.bookmarks,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onPressed: () => context.push('/bookmarks'),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              children: _categories
                  .map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(c),
                        selected: _selectedCategory == c,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = c),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.menu_book_outlined,
                              size: 56,
                              color: MuseoraColors.heritageBrown
                                  .withValues(alpha: 0.4)),
                          const SizedBox(height: 12),
                          const Text(
                            'Your Heritage Journal is empty.\nTap "New Note" to record museum observations or cultural discoveries.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, idx) {
                      final note = filtered[idx];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      note.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                  ),
                                  Chip(
                                    label: Text(note.category,
                                        style: const TextStyle(fontSize: 11)),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(note.content),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    note.updatedAt.split('T').first,
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit_outlined,
                                            size: 20),
                                        onPressed: () =>
                                            _openNoteEditor(existing: note),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete_outline,
                                            size: 20),
                                        onPressed: () => ref
                                            .read(notesProvider.notifier)
                                            .deleteNote(note.id),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
