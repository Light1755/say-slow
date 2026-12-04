import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/phrase.dart';

class PhraseStore {
  PhraseStore({Future<SharedPreferences> Function()? loader})
    : _loader = loader ?? SharedPreferences.getInstance;

  static const key = 'say_slow.phrases.v1';
  final Future<SharedPreferences> Function() _loader;

  Future<List<Phrase>> load() async {
    final prefs = await _loader();
    final raw = prefs.getString(key);
    if (raw == null || raw.trim().isEmpty) return defaultPhrases();
    final phrases = Phrase.listFromJson(raw);
    phrases.sort((a, b) => a.category.index.compareTo(b.category.index));
    return phrases;
  }

  Future<void> save(List<Phrase> phrases) async {
    final prefs = await _loader();
    final ok = await prefs.setString(
      key,
      jsonEncode(phrases.map((phrase) => phrase.toJson()).toList()),
    );
    if (!ok) throw StateError('Could not save phrases');
  }

  static List<Phrase> defaultPhrases() {
    final now = DateTime.now();
    const entries = [
      ('yes', 'Yes', PhraseCategory.basic),
      ('no', 'No', PhraseCategory.basic),
      ('please-wait', 'Please wait', PhraseCategory.basic),
      ('say-again', 'Can you say that again, slowly?', PhraseCategory.basic),
      ('cannot-speak', 'I cannot speak right now', PhraseCategory.basic),
      ('need-water', 'I need water', PhraseCategory.needs),
      ('need-rest', 'I need a break', PhraseCategory.needs),
      ('need-help', 'I need help', PhraseCategory.needs),
      ('not-understood', 'I did not understand', PhraseCategory.needs),
      ('ok', 'I am okay', PhraseCategory.feelings),
      ('not-ok', 'I am not okay', PhraseCategory.feelings),
      ('too-much', 'This is too much', PhraseCategory.feelings),
      ('safe-now', 'I need to stop', PhraseCategory.emergency),
      (
        'call-emergency',
        'Please call emergency services',
        PhraseCategory.emergency,
      ),
    ];
    return entries
        .map(
          (entry) => Phrase(
            id: 'starter-${entry.$1}',
            text: entry.$2,
            category: entry.$3,
            favorite: entry.$1 == 'cannot-speak' || entry.$1 == 'need-help',
            createdAt: now,
          ),
        )
        .toList();
  }
}
