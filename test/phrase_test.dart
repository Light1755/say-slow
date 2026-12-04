import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:say_slow/models/phrase.dart';

void main() {
  test('phrase JSON round trip', () {
    final phrase = Phrase(
      id: 'p',
      text: 'Please wait',
      category: PhraseCategory.basic,
      favorite: true,
      createdAt: DateTime.utc(2026),
    );
    final decoded = Phrase.listFromJson(jsonEncode([phrase.toJson()])).single;
    expect(decoded.text, phrase.text);
    expect(decoded.category, phrase.category);
    expect(decoded.favorite, isTrue);
  });

  test('invalid shape rejected', () {
    expect(() => Phrase.listFromJson('{}'), throwsA(isA<FormatException>()));
  });
}
