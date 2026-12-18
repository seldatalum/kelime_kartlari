import 'dart:math';
import 'activity.dart';
import 'card_lookup.dart';
import 'flashcard.dart';

enum RoundKind { daily, retry, scheduled }

void markAnswer(
  Activity data,
  DateTime now,
  String word,
  bool correct,
  RoundKind kind,
) {
  final key = wordKey(word);
  final day = data.days[dayKey(now)] as Map<String, dynamic>;
  if (kind == RoundKind.daily) {
    final first =
        day.putIfAbsent('dailyFirst', () => <String, dynamic>{}) as Map;
    first.putIfAbsent(key, () => correct);
  } else if (kind == RoundKind.retry && correct) {
    final done = Set<String>.from(day['resolved'] ?? []);
    day['resolved'] = (done..add(key)).toList();
  }
}

class DailyPlan {
  final List<Flashcard> today, missed, scheduled;
  final int count;
  DailyPlan(this.today, this.missed, this.scheduled, this.count);
  factory DailyPlan.build({
    required Activity data,
    required List<Flashcard> own,
    required Map<String, List<Flashcard>> decks,
    required String level,
    required int goal,
    required DateTime now,
  }) {
    final date = dayKey(now);
    final yesterday = dayKey(shift(now, -1));
    final last = <String, String>{};
    final pending = <String>{};
    for (final day in data.days.keys.toList()..sort()) {
      if (day.compareTo(date) > 0) continue;
      final entry = data.days[day];
      for (final w in List<String>.from(entry['words'] ?? [])) {
        last[wordKey(w)] = day;
      }
      final first = entry['dailyFirst'] as Map?;
      first?.forEach((k, v) {
        if (v == false) pending.add(k as String);
      });
      pending.removeAll(List<String>.from(entry['resolved'] ?? []));
    }
    final all = <String, Flashcard>{};
    final personal = <String>{};
    for (final c in own) {
      final key = wordKey(c.word);
      all[key] = c;
      personal.add(key);
      if (c.reviewedMs > 0) {
        final d = dayKey(DateTime.fromMillisecondsSinceEpoch(c.reviewedMs));
        if (d.compareTo(last[key] ?? '') > 0) last[key] = d;
      }
    }
    final levels = decks.keys.toList();
    final pos = levels.indexOf(level);
    final order = [
      if (pos >= 0) level,
      for (int i = 1; i <= levels.length; i++) ...[
        if (pos - i >= 0) levels[pos - i],
        if (pos + i < levels.length) levels[pos + i],
      ],
    ];
    final rank = <String, int>{};
    for (final l in order) {
      for (final c in decks[l]!) {
        final w = wordKey(c.word);
        all.putIfAbsent(w, () => c);
        rank.putIfAbsent(w, () => order.indexOf(l) + 1);
      }
    }
    final count = last.values.where((d) => d == date).length;
    final missed = [
      for (final key in pending)
        if (all.containsKey(key)) all[key]!,
    ];
    final scheduled = <Flashcard>[];
    final candidates = <String>[];
    for (final e in all.entries) {
      final w = e.key, c = e.value;
      if (pending.contains(w) || last[w] == date || w.isEmpty) continue;
      if (personal.contains(w) && c.reviewedMs > 0) {
        if (c.dueMs > now.millisecondsSinceEpoch) continue;
        if (last[w] == yesterday) {
          scheduled.add(c);
          continue;
        }
      }
      if (last[w] != yesterday) candidates.add(w);
    }
    final rng = Random(
      DateTime.utc(now.year, now.month, now.day).millisecondsSinceEpoch ~/
          86400000,
    );
    candidates.sort();
    final random = {for (final k in candidates) k: rng.nextInt(1 << 30)};
    int priority(String k) => personal.contains(k) ? 0 : rank[k]!;
    candidates.sort((a, b) {
      final cmp = (last[a] ?? '').compareTo(last[b] ?? '');
      if (cmp != 0) return cmp;
      final diff = priority(a) - priority(b);
      return diff == 0 ? random[a]! - random[b]! : diff;
    });
    final today = [
      for (final key in candidates.take((goal - count).clamp(0, 10))) all[key]!,
    ];
    final chosen = today.map((c) => c.id).toSet();
    for (final c in own) {
      final key = wordKey(c.word);
      if (c.reviewedMs > 0 &&
          c.dueMs <= now.millisecondsSinceEpoch &&
          !chosen.contains(c.id) &&
          !pending.contains(key) &&
          last[key] != yesterday) {
        scheduled.add(c);
      }
    }
    scheduled.sort((a, b) => a.dueMs.compareTo(b.dueMs));
    return DailyPlan(today, missed, scheduled, count);
  }
}
