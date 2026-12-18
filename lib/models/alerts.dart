import 'flashcard.dart';

List<DateTime> reminderDates(
  DateTime now,
  List<Flashcard> own,
  int pending,
  int minute,
) {
  final dates = <DateTime>{};
  void add(DateTime due) {
    final base = due.isBefore(now) ? now : due;
    var t = DateTime(
      base.year,
      base.month,
      base.day,
      minute ~/ 60,
      minute % 60,
    );
    if (t.isBefore(base) || !t.isAfter(now))
      t = DateTime(
        base.year,
        base.month,
        base.day + 1,
        minute ~/ 60,
        minute % 60,
      );
    dates.add(t);
  }

  if (pending > 0) add(now);
  for (final c in own) {
    if (c.reviewedMs > 0 && c.dueMs > 0)
      add(DateTime.fromMillisecondsSinceEpoch(c.dueMs));
  }
  return (dates.toList()..sort()).take(7).toList();
}
