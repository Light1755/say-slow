import 'package:flutter/material.dart';

import '../models/phrase.dart';
import '../services/app_controller.dart';
import 'paced_phrase_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.controller});
  final AppController controller;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  PhraseCategory? _category;
  bool _favoritesOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filter(widget.controller.phrases);
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('SaySlow', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          const Text(
            'Offline phrases. Tap to reveal one word at a time or show one clear phrase. No speech, account, cloud, or network.',
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              labelText: 'Search phrases',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<PhraseCategory?>(
                  initialValue: _category,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: [
                    const DropdownMenuItem<PhraseCategory?>(
                      value: null,
                      child: Text('All'),
                    ),
                    for (final category in PhraseCategory.values)
                      DropdownMenuItem<PhraseCategory?>(
                        value: category,
                        child: Text(category.label),
                      ),
                  ],
                  onChanged: (value) => setState(() => _category = value),
                ),
              ),
              const SizedBox(width: 12),
              FilterChip(
                label: const Text('Favorites'),
                selected: _favoritesOnly,
                onSelected: (value) => setState(() => _favoritesOnly = value),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (widget.controller.phrases.isEmpty)
            _Empty(message: 'No phrases yet. Use Add to create one.')
          else if (filtered.isEmpty)
            _Empty(
              message: 'No matching phrases. Clear filters or add a phrase.',
            )
          else
            for (final phrase in filtered) ...[
              _PhraseTile(phrase: phrase, controller: widget.controller),
              const SizedBox(height: 12),
            ],
        ],
      ),
    );
  }

  List<Phrase> _filter(List<Phrase> phrases) {
    final query = _query.trim().toLowerCase();
    return phrases.where((phrase) {
      final categoryMatch = _category == null || phrase.category == _category;
      final favoriteMatch = !_favoritesOnly || phrase.favorite;
      final queryMatch =
          query.isEmpty ||
          '${phrase.text} ${phrase.category.label}'.toLowerCase().contains(
            query,
          );
      return categoryMatch && favoriteMatch && queryMatch;
    }).toList();
  }
}

class _PhraseTile extends StatelessWidget {
  const _PhraseTile({required this.phrase, required this.controller});
  final Phrase phrase;
  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    phrase.text,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  tooltip: phrase.favorite ? 'Remove favorite' : 'Add favorite',
                  icon: Icon(phrase.favorite ? Icons.star : Icons.star_border),
                  onPressed: () => controller.toggleFavorite(phrase),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              phrase.category.label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => PacedPhraseScreen(phrase: phrase),
                ),
              ),
              icon: const Icon(Icons.visibility_outlined),
              label: const Text('Show phrase'),
            ),
            TextButton.icon(
              onPressed: () => _confirmDelete(context),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete phrase?'),
        content: Text('Delete "${phrase.text}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) await controller.deletePhrase(phrase.id);
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(message, textAlign: TextAlign.center),
      ),
    );
  }
}
