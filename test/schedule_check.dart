import 'package:kelime_kartlari/models/flashcard.dart';
import 'package:kelime_kartlari/models/review.dart';

void main() {
  final now = DateTime(2026, 12, 31, 23, 55);
  final fresh = Flashcard.fromMap('old', {'word': 'effort'});
  final missed = Flashcard.fromMap('retry', schedule(fresh, false, now));
  assert(dueCards([missed, fresh], now).single.id == 'old');
  assert(
    dueCards([fresh, missed], now.add(const Duration(minutes: 10))).first.id ==
        'retry',
  );
  var card = fresh;
  for (final days in [1, 3, 7, 14, 30, 30]) {
    card = Flashcard.fromMap('id', schedule(card, true, now));
    assert(card.dueMs == DateTime(2027, 1, days).millisecondsSinceEpoch);
  }
  assert(schedule(card, false, now)['stage'] == 0);
  // ignore: avoid_print
  print('Review checks passed.');
}
