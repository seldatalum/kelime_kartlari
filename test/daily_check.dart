import 'package:kelime_kartlari/models/daily.dart';
import 'package:kelime_kartlari/models/activity.dart';
import 'package:kelime_kartlari/models/flashcard.dart';
import 'package:kelime_kartlari/models/tongue.dart';
import 'package:kelime_kartlari/data/languages.dart';

void main() {
  for (final lang in Tongue.values) {
    var log = Activity();
    var now = DateTime(2026, 12, 31, 13);
    final decks = packs(lang);
    DailyPlan plan([int n = 10, List<Flashcard> own = const []]) =>
        DailyPlan.build(
          data: log,
          own: own,
          decks: decks,
          level: 'A1',
          goal: n,
          now: now,
        );
    void answer(Flashcard c, bool result, [RoundKind kind = RoundKind.daily]) {
      log.record(now, c.word, result, review: true);
      markAnswer(log, now, c.word, result, kind);
      log = Activity(log.encode());
    }

    final original = plan().today;
    assert(original.length == 10 && plan(5).today.length == 5);
    answer(original.first, false);
    assert(
      plan().today.length == 9 &&
          plan().missed.single.word == original.first.word,
    );
    for (final c in original.skip(1)) {
      answer(c, true);
    }
    assert(plan().today.isEmpty && plan(15).today.length == 5);
    answer(original.last, false, RoundKind.scheduled);
    assert(plan().missed.length == 1);
    now = shift(now, 1);
    assert(plan().count == 0 && plan().today.length == 10);
    assert(!plan().today.any(original.contains));
    answer(original.first, false, RoundKind.retry);
    assert(plan().missed.length == 1);
    answer(original.first, true, RoundKind.retry);
    assert(plan().missed.isEmpty && plan().count == 1);
    final old = Flashcard(
      id: 'x',
      word: original.last.word,
      meaning: 'test',
      example: '',
      reviewedMs: shift(now, -1).millisecondsSinceEpoch,
      dueMs: now.millisecondsSinceEpoch,
    );
    assert(plan(10, [old]).scheduled.single.id == 'x');
    assert(!plan(10, [old]).today.any((c) => c.word == old.word));
    for (var i = 0; i < 20; i++) {
      final today = plan().today;
      for (final c in today) {
        answer(c, true);
      }
      now = shift(now, 1);
      assert(plan().today.length == 10 && !plan().today.any(today.contains));
    }
  }
}
