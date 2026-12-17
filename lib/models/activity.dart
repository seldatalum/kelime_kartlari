import 'dart:convert';
import 'flashcard.dart';

String normalize(String value) => value
    .trim()
    .replaceAll('’', "'")
    .replaceAll(RegExp(r'\s+'), ' ')
    .toLowerCase();
String dayKey(DateTime d) => d.toIso8601String().split('T').first;
DateTime shift(DateTime d, int days) => DateTime(d.year, d.month, d.day + days);

List<String> choices(Flashcard card, Iterable<Flashcard> source) {
  final options = <String, String>{};
  for (final other in source) {
    if (normalize(other.word) != normalize(card.word) &&
        normalize(other.meaning) != normalize(card.meaning) &&
        other.meaning.trim().isNotEmpty) {
      options[normalize(other.meaning)] = other.meaning;
    }
  }
  return [card.meaning, ...(options.values.toList()..shuffle()).take(3)]
    ..shuffle();
}

class Activity {
  final Map<String, dynamic> days;
  Activity([String? raw])
    : days = raw == null ? {} : jsonDecode(raw) as Map<String, dynamic>;
  String encode() => jsonEncode(days);
  int value(DateTime date, String key) => days[dayKey(date)]?[key] ?? 0;
  int total(String key) =>
      days.values.fold<int>(0, (s, d) => s + (d[key] as int? ?? 0));
  Set<String> words(DateTime date) =>
      Set<String>.from(days[dayKey(date)]?['words'] ?? []);
  int get xp => total('xp');
  int streak(DateTime date) {
    var cursor = value(date, 'n') > 0 ? date : shift(date, -1);
    var n = 0;
    while (value(cursor, 'n') > 0) {
      n++;
      cursor = shift(cursor, -1);
    }
    return n;
  }

  int get best {
    var run = 0, maximum = 0;
    DateTime? last;
    for (final key in days.keys.toList()..sort()) {
      final date = DateTime.parse(key);
      run = last != null && shift(last, 1) == date ? run + 1 : 1;
      if (run > maximum) maximum = run;
      last = date;
    }
    return maximum;
  }

  int record(DateTime date, String word, bool correct, {bool review = false}) {
    final d = days.putIfAbsent(dayKey(date), () => <String, dynamic>{});
    final points = correct ? 10 : 2;
    void add(String key, int amount) {
      d[key] = (d[key] ?? 0) + amount;
    }

    add('n', 1);
    add('xp', points);
    if (!review) {
      add('tested', 1);
      if (correct) add('correct', 1);
    }
    d['words'] = (words(date)..add(normalize(word))).toList();
    return points;
  }
}
