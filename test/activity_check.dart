import 'package:kelime_kartlari/models/activity.dart';
import 'package:kelime_kartlari/data/decks.dart';
import 'package:kelime_kartlari/models/flashcard.dart';

void main() {
  assert(decks.length == 6);
  final ids = <String>{};
  for (final deck in decks.values) {
    assert(deck.length == 20);
    for (final c in deck) {
      assert(ids.add(c.id));
      assert(c.meaning.isNotEmpty && c.example.toLowerCase().contains(c.word));
      final answers = choices(c, deck);
      assert(answers.contains(c.meaning) && answers.toSet().length == 4);
    }
  }
  const a = Flashcard(id: '1', word: 'rain', meaning: 'yağmur', example: '');
  const b = Flashcard(id: '2', word: 'Rain', meaning: 'yağmak', example: '');
  assert(choices(a, [a, b]).length == 1);
  assert(normalize("  Don’t   stop  ") == "don't stop");
  final data = Activity();
  final date = DateTime(2026, 12, 31);
  assert(data.streak(date) == 0);
  data.record(date, 'Rain', true, review: true);
  data.record(date, 'rain', false);
  data.record(shift(date, 1), 'snow', true);
  assert(data.words(date).length == 1);
  final copy = Activity(data.encode());
  assert(
    copy.xp == 22 && copy.total('tested') == 2 && copy.total('correct') == 1,
  );
  assert(copy.streak(shift(date, 2)) == 2);
  assert(copy.streak(shift(date, 3)) == 0);
  copy.record(shift(date, 3), 'book', true);
  assert(copy.streak(shift(date, 3)) == 1 && copy.best == 2);
  // ignore: avoid_print
  print('120 cards, quizzes, XP, dates and persistence OK');
}
