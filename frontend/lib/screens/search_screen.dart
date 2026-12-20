import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/app_providers.dart';
import '../theme/app_theme.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';
  String _selectedCategory = 'all';
  List<String> _recent = [];

  static const _suggestions = [
    'Chola',
    'Keeladi',
    'Nataraja',
    'Chennai',
    'Sangam',
    'Palm-Leaf',
    'Rosetta',
  ];

  @override
  void initState() {
    super.initState();
    _loadRecent();
  }

  Future<void> _loadRecent() async {
    final rec = await ref.read(localDbProvider).getRecentSearches();
    if (mounted) setState(() => _recent = rec);
  }

  void _applySearch(String term) {
    _controller.text = term;
    setState(() => _query = term.trim());
    if (term.trim().isNotEmpty) {
      ref
          .read(localDbProvider)
          .addRecentSearch(term)
          .then((_) => _loadRecent());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final catalogAsync = ref.watch(catalogProvider);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search museums, artifacts, periods...',
            border: InputBorder.none,
            suffixIcon: _query.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _controller.clear();
                      setState(() => _query = '');
                    },
                  )
                : null,
          ),
          onChanged: (v) => setState(() => _query = v.trim()),
          onSubmitted: _applySearch,
        ),
      ),
      body: catalogAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (bundle) {
          final q = _query.toLowerCase();
          if (q.isEmpty) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_recent.isNotEmpty) ...[
                  Text('Recent Searches',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _recent
                        .map((r) => ActionChip(
                              avatar: const Icon(Icons.history, size: 16),
                              label: Text(r),
                              onPressed: () => _applySearch(r),
                            ))
                        .toList(),
                  ),
                  const SizedBox(height: 18),
                ],
                Text('Suggested Heritage Topics',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _suggestions
                      .map((s) => ActionChip(
                            avatar: const Icon(Icons.auto_awesome,
                                size: 16, color: MuseoraColors.antiqueGold),
                            label: Text(s),
                            onPressed: () => _applySearch(s),
                          ))
                      .toList(),
                ),
              ],
            );
          }

          final museums = bundle.museums
              .where((m) =>
                  m.name.toLowerCase().contains(q) ||
                  m.location.toLowerCase().contains(q) ||
                  m.historicalBackground.toLowerCase().contains(q))
              .toList();

          final artifacts = bundle.artifacts.where((a) {
            final catOk =
                _selectedCategory == 'all' || a.categoryId == _selectedCategory;
            final textOk = a.title.toLowerCase().contains(q) ||
                a.historicalPeriod.toLowerCase().contains(q) ||
                a.origin.toLowerCase().contains(q) ||
                a.description.toLowerCase().contains(q);
            return catOk && textOk;
          }).toList();

          final activities = bundle.activities.where((a) {
            final catOk =
                _selectedCategory == 'all' || a.categoryId == _selectedCategory;
            final textOk = a.title.toLowerCase().contains(q) ||
                a.prompt.toLowerCase().contains(q);
            return catOk && textOk;
          }).toList();

          final timeline = bundle.timeline
              .where((t) =>
                  t.eraTitle.toLowerCase().contains(q) ||
                  t.summary.toLowerCase().contains(q))
              .toList();

          final total = museums.length +
              artifacts.length +
              activities.length +
              timeline.length;

          return Column(
            children: [
              SizedBox(
                height: 48,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: const Text('All'),
                        selected: _selectedCategory == 'all',
                        onSelected: (_) =>
                            setState(() => _selectedCategory = 'all'),
                      ),
                    ),
                    ...bundle.categories.map(
                      (c) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(c.name),
                          selected: _selectedCategory == c.id,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = c.id),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: total == 0
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.search_off, size: 52),
                              const SizedBox(height: 10),
                              Text('No results found for "$_query".'),
                            ],
                          ),
                        ),
                      )
                    : ListView(
                        padding: const EdgeInsets.all(16),
                        children: [
                          if (museums.isNotEmpty) ...[
                            Text('Museums (${museums.length})',
                                style: Theme.of(context).textTheme.titleMedium),
                            ...museums.map((m) => ListTile(
                                  leading: const Icon(Icons.account_balance),
                                  title: Text(m.name),
                                  subtitle: Text(m.location),
                                  onTap: () => context.push('/museum/${m.id}'),
                                )),
                            const Divider(),
                          ],
                          if (artifacts.isNotEmpty) ...[
                            Text('Artifacts (${artifacts.length})',
                                style: Theme.of(context).textTheme.titleMedium),
                            ...artifacts.map((a) => ListTile(
                                  leading: const Icon(Icons.museum_outlined),
                                  title: Text(a.title),
                                  subtitle: Text(a.historicalPeriod),
                                  onTap: () =>
                                      context.push('/artifact/${a.id}'),
                                )),
                            const Divider(),
                          ],
                          if (activities.isNotEmpty) ...[
                            Text('Activities (${activities.length})',
                                style: Theme.of(context).textTheme.titleMedium),
                            ...activities.map((a) => ListTile(
                                  leading: const Icon(Icons.extension_outlined),
                                  title: Text(a.title),
                                  subtitle: Text(a.difficulty),
                                  onTap: () =>
                                      context.push('/activity/${a.id}'),
                                )),
                            const Divider(),
                          ],
                          if (timeline.isNotEmpty) ...[
                            Text('Timeline Eras (${timeline.length})',
                                style: Theme.of(context).textTheme.titleMedium),
                            ...timeline.map((t) => ListTile(
                                  leading: const Icon(Icons.timeline),
                                  title: Text(t.eraTitle),
                                  subtitle: Text(t.periodRange),
                                  onTap: () => context.push('/timeline'),
                                )),
                          ],
                        ],
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
