import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_providers.dart';
import '../theme/app_theme.dart';

class ActivityRunnerScreen extends ConsumerStatefulWidget {
  final String activityId;
  const ActivityRunnerScreen({super.key, required this.activityId});

  @override
  ConsumerState<ActivityRunnerScreen> createState() =>
      _ActivityRunnerScreenState();
}

class _ActivityRunnerScreenState extends ConsumerState<ActivityRunnerScreen> {
  String? _selectedOption;
  bool _submitted = false;
  bool _showHint = false;
  final TextEditingController _reflectionController = TextEditingController();

  @override
  void dispose() {
    _reflectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final catalogAsync = ref.watch(catalogProvider);

    return catalogAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (err, _) => Scaffold(
        appBar: AppBar(),
        body: Center(child: Text('Error: $err')),
      ),
      data: (bundle) {
        final activity = bundle.activities.firstWhere(
          (a) => a.id == widget.activityId,
          orElse: () => bundle.activities.first,
        );
        final isReflectionType = activity.activityType == 'observation' ||
            activity.activityType == 'reflection';

        final isCorrect = isReflectionType
            ? (_selectedOption != null ||
                _reflectionController.text.trim().isNotEmpty)
            : (_selectedOption?.trim().toLowerCase() ==
                activity.correctAnswer.trim().toLowerCase());

        final currentIndex =
            bundle.activities.indexWhere((a) => a.id == activity.id);
        final nextActivity =
            currentIndex >= 0 && currentIndex + 1 < bundle.activities.length
                ? bundle.activities[currentIndex + 1]
                : null;

        return Scaffold(
          appBar: AppBar(
            title: Text(activity.title),
            actions: [
              IconButton(
                tooltip: 'Show Hint',
                icon: const Icon(Icons.lightbulb_outline),
                onPressed: () => setState(() => _showHint = !_showHint),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Wrap(
                spacing: 8,
                children: [
                  Chip(label: Text(activity.activityType.replaceAll('_', ' '))),
                  Chip(label: Text(activity.difficulty)),
                  Chip(label: Text('+${activity.points} pts')),
                ],
              ),
              const SizedBox(height: 14),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    activity.prompt,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
              if (_showHint && activity.hint.isNotEmpty) ...[
                const SizedBox(height: 10),
                Card(
                  color: MuseoraColors.antiqueGold.withValues(alpha: 0.16),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        const Icon(Icons.lightbulb,
                            color: MuseoraColors.heritageBrown),
                        const SizedBox(width: 10),
                        Expanded(child: Text('Hint: ${activity.hint}')),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              if (isReflectionType) ...[
                TextField(
                  controller: _reflectionController,
                  maxLines: 4,
                  enabled: !_submitted,
                  decoration: const InputDecoration(
                    labelText: 'Record your observation / reflection',
                    hintText: 'Write what you noticed or reflected on...',
                  ),
                ),
                const SizedBox(height: 12),
              ],
              ...activity.options.map((opt) {
                final selected = _selectedOption == opt;
                Color? tileColor;
                if (_submitted) {
                  if (opt.toLowerCase() ==
                      activity.correctAnswer.toLowerCase()) {
                    tileColor = Colors.green.withValues(alpha: 0.15);
                  } else if (selected && !isCorrect) {
                    tileColor = Colors.red.withValues(alpha: 0.14);
                  }
                }
                return Card(
                  color: tileColor,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: RadioListTile<String>(
                    value: opt,
                    groupValue: _selectedOption,
                    title: Text(opt),
                    onChanged: _submitted
                        ? null
                        : (val) => setState(() => _selectedOption = val),
                  ),
                );
              }),
              const SizedBox(height: 14),
              if (!_submitted)
                ElevatedButton.icon(
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Submit Answer'),
                  onPressed: (_selectedOption == null &&
                          _reflectionController.text.trim().isEmpty)
                      ? null
                      : () async {
                          setState(() => _submitted = true);
                          final ans =
                              _reflectionController.text.trim().isNotEmpty
                                  ? _reflectionController.text.trim()
                                  : (_selectedOption ?? '');
                          final awarded = isCorrect ? activity.points : 5;
                          await ref
                              .read(progressProvider.notifier)
                              .completeActivity(activity.id, awarded, ans);
                        },
                ),
              if (_submitted) ...[
                Card(
                  color: isCorrect
                      ? Colors.green.withValues(alpha: 0.12)
                      : MuseoraColors.terracotta.withValues(alpha: 0.12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              isCorrect ? Icons.verified : Icons.info_outline,
                              color: isCorrect
                                  ? Colors.green.shade700
                                  : MuseoraColors.terracotta,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              isCorrect
                                  ? 'Well Done! (+${activity.points} pts)'
                                  : 'Keep Exploring! (+5 pts)',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (!isCorrect && !isReflectionType)
                          Text(
                            'Correct answer: ${activity.correctAnswer}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        const SizedBox(height: 6),
                        Text(activity.explanation),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            _submitted = false;
                            _selectedOption = null;
                          });
                        },
                        child: const Text('Try Again'),
                      ),
                    ),
                    if (nextActivity != null) ...[
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            context.pushReplacement(
                                '/activity/${nextActivity.id}');
                          },
                          child: const Text('Next Activity'),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
