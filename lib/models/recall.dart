import 'activity.dart';
import 'card_lookup.dart';
import 'flashcard.dart';

void recordMistake(Activity data, DateTime date, String word, bool right) {
  final day = data.days[dayKey(date)] as Map;
  final marks = day.putIfAbsent('recall', () => <String, dynamic>{}) as Map;
  final key = wordKey(word);
  final history = (marks[key] as String?) ?? '';
  marks[key] = (history + (right ? '1' : '0'))
      .split('')
      .reversed
      .take(6)
      .toList()
      .reversed
      .join();
}

List<Flashcard> hardWords(Activity data, Iterable<Flashcard> pool) {
  final hist = <String, String>{};
  for (final day in data.days.keys.toList()..sort()) {
    final map = data.days[day]['recall'] as Map?;
    map?.forEach((k, v) {
      final s = (hist[k] ?? '') + v.toString();
      hist[k as String] = s.length > 6 ? s.substring(s.length - 6) : s;
    });
  }
  final seen = <String>{};
  return pool.where((c) {
    final key = wordKey(c.word), h = hist[key] ?? '';
    return h.contains('0') &&
        !h.endsWith('11') &&
        '0'.allMatches(h.split('11').last).length >= 2 &&
        seen.add(key);
  }).toList();
}

List<Flashcard> distinctPairs(List<Flashcard> cards) {
  final words = <String>{}, meanings = <String>{};
  return (cards.toList()..shuffle())
      .where((c) {
        final w = wordKey(c.word), m = normalize(c.meaning);
        if (w.isEmpty || m.isEmpty || words.contains(w) || meanings.contains(m))
          return false;
        words.add(w);
        meanings.add(m);
        return true;
      })
      .take(5)
      .toList();
}

String? gap(Flashcard card) {
  var target = card.word.trim();
  if (target.isEmpty || card.example.isEmpty) return null;
  final re = RegExp(
    r'(?<![\p{L}\p{M}])' +
        RegExp.escape(target) +
        (card.language.name == 'ko'
            ? r'(?=[은는이가을를에도과와]|[^가-힣]|$)'
            : r'(?![\p{L}\p{M}])'),
    unicode: true,
    caseSensitive: false,
  );
  if (!re.hasMatch(card.example)) return null;
  return card.example.replaceAll(re, '_____');
}
