import '../models/tongue.dart';

class Flashcard {
  final Tongue language;
  final String id;
  final String word;
  final String meaning;
  final String example;

  final int stage;
  final int dueMs;
  final int reviewedMs;

  const Flashcard({
    this.language = Tongue.en,
    this.stage = 0,
    this.dueMs = 0,
    this.reviewedMs = 0,
    required this.id,
    required this.word,
    required this.meaning,
    required this.example,
  });

  factory Flashcard.fromMap(String id, Map<String, dynamic> map) {
    return Flashcard(
      id: id,
      language: Tongue.read(map["language"]),
      stage: map['stage'] as int? ?? 0,
      dueMs: map['dueMs'] as int? ?? 0,
      reviewedMs: map['reviewedMs'] as int? ?? 0,
      word: map['word'] ?? '',
      meaning: map['meaning'] ?? '',
      example: map['example'] ?? '',
    );
  }
}
