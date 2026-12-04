import 'dart:math';

import 'package:flutter/foundation.dart';

import '../models/phrase.dart';
import 'phrase_store.dart';

class AppController extends ChangeNotifier {
  AppController({PhraseStore? store}) : _store = store ?? PhraseStore();

  final PhraseStore _store;
  final _random = Random();

  List<Phrase> _phrases = const [];
  bool _isLoading = true;
  String? _error;

  List<Phrase> get phrases => List.unmodifiable(_phrases);
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _phrases = await _store.load();
    } on FormatException {
      _error = 'Saved phrases are corrupt. Local data was not changed.';
    } catch (_) {
      _error = 'Could not load local phrases.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addPhrase(String text, PhraseCategory category) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return false;
    return _mutate(() async {
      final next = [
        Phrase(
          id: 'phrase-${DateTime.now().microsecondsSinceEpoch}-${_random.nextInt(1000000000)}',
          text: trimmed,
          category: category,
          favorite: false,
          createdAt: DateTime.now(),
        ),
        ..._phrases,
      ];
      await _store.save(next);
      _phrases = next;
    });
  }

  Future<bool> toggleFavorite(Phrase phrase) async {
    return _mutate(() async {
      final next = _phrases
          .map(
            (existing) => existing.id == phrase.id
                ? existing.copyWith(favorite: !existing.favorite)
                : existing,
          )
          .toList();
      await _store.save(next);
      _phrases = next;
    });
  }

  Future<bool> deletePhrase(String id) async {
    return _mutate(() async {
      final next = _phrases.where((phrase) => phrase.id != id).toList();
      await _store.save(next);
      _phrases = next;
    });
  }

  Future<bool> _mutate(Future<void> Function() action) async {
    try {
      await action();
      _error = null;
      notifyListeners();
      return true;
    } catch (_) {
      _error = 'Could not save local phrases.';
      notifyListeners();
      return false;
    }
  }
}
