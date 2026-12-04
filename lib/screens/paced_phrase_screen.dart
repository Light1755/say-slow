import 'package:flutter/material.dart';

import '../models/phrase.dart';

class PacedPhraseScreen extends StatefulWidget {
  const PacedPhraseScreen({super.key, required this.phrase});
  final Phrase phrase;

  @override
  State<PacedPhraseScreen> createState() => _PacedPhraseScreenState();
}

class _PacedPhraseScreenState extends State<PacedPhraseScreen> {
  int _revealed = 1;
  bool _onlyPhrase = false;

  @override
  Widget build(BuildContext context) {
    final words = widget.phrase.text
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();
    final shownWords = _onlyPhrase
        ? words
        : words.take(_revealed.clamp(1, words.length)).toList();
    final phrase = shownWords.join(' ');
    final atEnd = _revealed >= words.length;
    return Scaffold(
      appBar: AppBar(title: const Text('Show phrase')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            if (!_onlyPhrase)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => setState(
                        () =>
                            _revealed = (_revealed - 1).clamp(1, words.length),
                      ),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Previous word'),
                    ),
                    Text(
                      '${_revealed.clamp(1, words.length)} / ${words.length}',
                    ),
                    OutlinedButton.icon(
                      onPressed: atEnd
                          ? null
                          : () => setState(() => _revealed = _revealed + 1),
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Reveal next word'),
                    ),
                  ],
                ),
              ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: SelectableText(
                  phrase,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => setState(() => _onlyPhrase = !_onlyPhrase),
              icon: Icon(
                _onlyPhrase ? Icons.grid_view_outlined : Icons.fullscreen,
              ),
              label: Text(
                _onlyPhrase ? 'Exit show me only this' : 'Show me only this',
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => setState(() {
                _revealed = 1;
                _onlyPhrase = false;
              }),
              icon: const Icon(Icons.refresh),
              label: const Text('Start over'),
            ),
          ],
        ),
      ),
    );
  }
}
