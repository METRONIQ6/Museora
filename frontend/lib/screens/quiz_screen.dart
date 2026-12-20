import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/models.dart';
import '../providers/app_providers.dart';
import '../theme/app_theme.dart';

class QuizScreen extends ConsumerStatefulWidget {
  const QuizScreen({super.key});

  @override
  ConsumerState<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends ConsumerState<QuizScreen> {
  String _selectedCategory = 'all';
  String _selectedDifficulty = 'All';
  bool _quizStarted = false;
  bool _quizFinished = false;
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;
  bool _answeredCurrent = false;
  List<QuizQuestion> _activeQuestions = [];

  void _startQuiz(List<QuizQuestion> allQuestions) {
    final filtered = allQuestions.where((q) {
      final catOk =
          _selectedCategory == 'all' || q.categoryId == _selectedCategory;
      final diffOk =
          _selectedDifficulty == 'All' || q.difficulty == _selectedDifficulty;
      return catOk && diffOk;
    }).toList();

    final list = filtered.take(10).toList();
    setState(() {
      _activeQuestions = list;
      _quizStarted = true;
      _quizFinished = false;
      _currentIndex = 0;
      _score = 0;
      _selectedOptionIndex = null;
      _answeredCurrent = false;
    });
  }

  Future<void> _nextStep() async {
    if (_currentIndex + 1 < _activeQuestions.length) {
      setState(() {
        _currentIndex++;
        _selectedOptionIndex = null;
        _answeredCurrent = false;
      });
    } else {
      await ref.read(progressProvider.notifier).recordQuizResult(
            categoryId: _selectedCategory,
            difficulty: _selectedDifficulty,
            score: _score,
            totalQuestions: _activeQuestions.length,
          );
      setState(() {
        _quizFinished = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final catalogAsync = ref.watch(catalogProvider);
    final progress = ref.watch(progressProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Heritage Quiz')),
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (bundle) {
          if (!_quizStarted) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Configure Your Quiz',
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: _selectedCategory,
                          decoration:
                              const InputDecoration(labelText: 'Category'),
                          items: [
                            const DropdownMenuItem(
                                value: 'all',
                                child: Text('All Heritage Categories')),
                            ...bundle.categories.map((c) => DropdownMenuItem(
                                  value: c.id,
                                  child: Text(c.name),
                                )),
                          ],
                          onChanged: (v) =>
                              setState(() => _selectedCategory = v ?? 'all'),
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: _selectedDifficulty,
                          decoration:
                              const InputDecoration(labelText: 'Difficulty'),
                          items: const [
                            DropdownMenuItem(
                                value: 'All', child: Text('All Levels')),
                            DropdownMenuItem(
                                value: 'Beginner', child: Text('Beginner')),
                            DropdownMenuItem(
                                value: 'Intermediate',
                                child: Text('Intermediate')),
                            DropdownMenuItem(
                                value: 'Advanced', child: Text('Advanced')),
                          ],
                          onChanged: (v) =>
                              setState(() => _selectedDifficulty = v ?? 'All'),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Start Quiz'),
                            onPressed: () => _startQuiz(bundle.quizzes),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text('Quiz History (${progress.quizResults.length})',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                if (progress.quizResults.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                          'No quizzes completed yet. Start your first quiz!'),
                    ),
                  )
                else
                  ...progress.quizResults.take(10).map(
                        (r) => Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: MuseoraColors.antiqueGold
                                  .withValues(alpha: 0.2),
                              child: Text('${r.percentage.round()}%',
                                  style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold)),
                            ),
                            title: Text(
                                'Score: ${r.score} / ${r.totalQuestions} (${r.difficulty})'),
                            subtitle: Text(r.completedAt.split('T').first),
                          ),
                        ),
                      ),
              ],
            );
          }

          if (_activeQuestions.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('No questions matched that filter.'),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => setState(() => _quizStarted = false),
                      child: const Text('Change Filter'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (_quizFinished) {
            final pct = (_score * 100 / _activeQuestions.length).round();
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.emoji_events,
                            size: 64, color: MuseoraColors.antiqueGold),
                        const SizedBox(height: 12),
                        Text('Quiz Complete!',
                            style: Theme.of(context).textTheme.headlineMedium),
                        const SizedBox(height: 8),
                        Text(
                          'You scored $_score out of ${_activeQuestions.length} ($pct%)',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () =>
                                    setState(() => _quizStarted = false),
                                child: const Text('Quiz Menu'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () => _startQuiz(bundle.quizzes),
                                child: const Text('Retry Quiz'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }

          final q = _activeQuestions[_currentIndex];
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                      'Question ${_currentIndex + 1} of ${_activeQuestions.length}'),
                  Text('Score: $_score',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: (_currentIndex + 1) / _activeQuestions.length,
                color: MuseoraColors.antiqueGold,
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Chip(label: Text(q.difficulty)),
                      const SizedBox(height: 8),
                      Text(q.question,
                          style: Theme.of(context).textTheme.titleMedium),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ...List.generate(q.options.length, (i) {
                Color? cardColor;
                if (_answeredCurrent) {
                  if (i == q.correctIndex) {
                    cardColor = Colors.green.withValues(alpha: 0.16);
                  } else if (i == _selectedOptionIndex) {
                    cardColor = Colors.red.withValues(alpha: 0.14);
                  }
                }
                return Card(
                  color: cardColor,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: RadioListTile<int>(
                    value: i,
                    groupValue: _selectedOptionIndex,
                    title: Text(q.options[i]),
                    onChanged: _answeredCurrent
                        ? null
                        : (val) {
                            setState(() {
                              _selectedOptionIndex = val;
                              _answeredCurrent = true;
                              if (val == q.correctIndex) _score++;
                            });
                          },
                  ),
                );
              }),
              if (_answeredCurrent) ...[
                Card(
                  color: MuseoraColors.antiqueGold.withValues(alpha: 0.14),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selectedOptionIndex == q.correctIndex
                              ? 'Correct!'
                              : 'Incorrect',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(q.explanation),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _nextStep,
                  child: Text(
                    _currentIndex + 1 < _activeQuestions.length
                        ? 'Next Question'
                        : 'Finish Quiz',
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
