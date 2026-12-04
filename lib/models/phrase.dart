import 'dart:convert';

enum PhraseCategory {
  basic('basic', 'Basic'),
  needs('needs', 'Needs'),
  feelings('feelings', 'Feelings'),
  medical('medical', 'Medical'),
  family('family', 'Family'),
  work('work', 'Work'),
  emergency('emergency', 'Emergency'),
  custom('custom', 'Custom');

  const PhraseCategory(this.key, this.label);
  final String key;
  final String label;

  static PhraseCategory fromKey(String? key) =>
      values.firstWhere((value) => value.key == key, orElse: () => custom);
}

class Phrase {
  const Phrase({
    required this.id,
    required this.text,
    required this.category,
    required this.favorite,
    required this.createdAt,
  });

  final String id;
  final String text;
  final PhraseCategory category;
  final bool favorite;
  final DateTime createdAt;

  Phrase copyWith({
    String? id,
    String? text,
    PhraseCategory? category,
    bool? favorite,
    DateTime? createdAt,
  }) => Phrase(
    id: id ?? this.id,
    text: text ?? this.text,
    category: category ?? this.category,
    favorite: favorite ?? this.favorite,
    createdAt: createdAt ?? this.createdAt,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'text': text,
    'category': category.key,
    'favorite': favorite,
    'createdAt': createdAt.toIso8601String(),
  };

  static Phrase fromJson(Map<String, dynamic> json) => Phrase(
    id: json['id'] as String? ?? '',
    text: json['text'] as String? ?? '',
    category: PhraseCategory.fromKey(json['category'] as String?),
    favorite: json['favorite'] as bool? ?? false,
    createdAt:
        DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
  );

  static List<Phrase> listFromJson(String source) {
    final decoded = jsonDecode(source);
    if (decoded is! List) throw const FormatException('Expected JSON list');
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Phrase.fromJson)
        .where(
          (phrase) => phrase.id.isNotEmpty && phrase.text.trim().isNotEmpty,
        )
        .toList();
  }
}
