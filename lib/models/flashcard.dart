class Flashcard {
  final String id;
  final String word;
  final String meaning;
  final String example;

  Flashcard({
    required this.id,
    required this.word,
    required this.meaning,
    required this.example,
  });

  factory Flashcard.fromMap(String id, Map<String, dynamic> map) {
    return Flashcard(
      id: id,
      word: map['word'] ?? '',
      meaning: map['meaning'] ?? '',
      example: map['example'] ?? '',
    );
  }
}