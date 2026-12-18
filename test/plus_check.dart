import 'package:kelime_kartlari/data/visual.dart';
import 'package:kelime_kartlari/data/languages.dart';
import 'package:kelime_kartlari/models/flashcard.dart';
import 'package:kelime_kartlari/models/activity.dart';
import 'package:kelime_kartlari/models/alerts.dart';
import 'package:kelime_kartlari/models/daily.dart';
import 'package:kelime_kartlari/models/recall.dart';
import 'package:kelime_kartlari/models/card_lookup.dart';
import 'package:kelime_kartlari/models/tongue.dart';

void main() {
  final day = DateTime(2026, 12, 31, 19, 4);
  assert(reminderDates(day, [], 0, 1140).isEmpty);
  assert(reminderDates(day, [], 1, 1140).single == DateTime(2027, 1, 1, 19));
  final dates = reminderDates(
    day,
    [
      for (int i = 0; i < 13; i++)
        Flashcard(
          id: '$i',
          word: 'x',
          meaning: 'x',
          example: '',
          reviewedMs: 1,
          dueMs: shift(day, i).millisecondsSinceEpoch,
        ),
    ],
    2,
    1140,
  );
  assert(dates.length == 7 && dates.first == DateTime(2027, 1, 1, 19));
  for (final t in Tongue.values) {
    final levels = packs(t), topics = visuals(t);
    final visual = topics.values.expand((e) => e).toList();
    final pool = [...levels.values.expand((e) => e), ...visual];
    assert(
      pool.every(
        (c) =>
            c.language == t &&
            c.word.trim().isNotEmpty &&
            c.meaning.trim().isNotEmpty,
      ),
    );
    assert(pool.length == pool.map((c) => wordKey(c.word)).toSet().length);
    assert(visual.length >= 1000 && visual.every((c) => picture(c).isNotEmpty));
    final gaps = levels.values
        .map((cs) => cs.where((c) => gap(c) != null).length)
        .toList();
    // ignore: avoid_print
    print(
      '${t.title} ${pool.length} • visual ${visual.length} • gaps $gaps • topics ${topics.length}',
    );
    assert(gaps.every((n) => n > 0));
    final sample = pool.first;
    var log = Activity();
    for (final ok in [false, false, true, true]) {
      log.record(day, sample.word, ok);
      recordMistake(log, day, sample.word, ok);
      log = Activity(log.encode());
      final n = log.value(day, 'n');
      assert(hardWords(log, pool).length == (n == 2 || n == 3 ? 1 : 0));
    }
    final pairs = distinctPairs([...pool, ...pool]);
    assert(
      pairs.length == 5 && pairs.map((c) => c.meaning).toSet().length == 5,
    );
    final plan = DailyPlan.build(
      data: log,
      own: [],
      decks: {...levels, 'Görsel': visual},
      level: 'A1',
      goal: 50,
      now: day,
    );
    assert(plan.today.length == 10 && !plan.today.contains(sample));
  }
}
