import 'dart:convert';
import 'activity.dart';
import 'flashcard.dart';

String wordKey(String value) =>
    normalize(value.replaceAll('İ', 'I')).replaceAll('i\u0307', 'i');

String wordId(String word) {
  final key = wordKey(word);
  final bytes = utf8.encode(key);
  if (bytes.isEmpty || bytes.length > 1050) {
    throw const FormatException('Geçersiz kelime uzunluğu.');
  }
  return 'word_${base64Url.encode(bytes)}';
}

Flashcard? matchWord(
  Iterable<Flashcard> cards,
  String word, {
  String? exceptId,
}) {
  final key = wordKey(word);
  if (key.isEmpty) return null;
  for (final c in cards) {
    if (c.id != exceptId && wordKey(c.word) == key) return c;
  }
  return null;
}
