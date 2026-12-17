import 'flashcard.dart';

const intervals = [1, 3, 7, 14, 30];

Map<String, int> schedule(Flashcard card, bool known, DateTime now) {
  final index = card.stage.clamp(0, intervals.length - 1);
  final due = known
      ? DateTime(now.year, now.month, now.day + intervals[index])
      : now.add(const Duration(minutes: 10));
  return {
    'stage': known ? index + 1 : 0,
    'reviewedMs': now.millisecondsSinceEpoch,
    'dueMs': due.millisecondsSinceEpoch,
  };
}

List<Flashcard> dueCards(List<Flashcard> cards, DateTime now) {
  final queue = cards
      .where((c) => c.dueMs <= now.millisecondsSinceEpoch)
      .toList();
  queue.sort((a, b) {
    if (a.dueMs == 0 && b.dueMs != 0) return 1;
    if (b.dueMs == 0 && a.dueMs != 0) return -1;
    return a.dueMs.compareTo(b.dueMs);
  });
  return queue;
}
