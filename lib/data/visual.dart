import '../models/flashcard.dart';
import '../models/tongue.dart';
import '../models/card_lookup.dart';
import 'languages.dart';
import 'visual_rows.dart';
export 'visual_rows.dart' show unicodeNotice;

final _sets = <Tongue, Map<String, List<Flashcard>>>{};
final _pictures = <Tongue, Map<String, String>>{};
Map<String, List<Flashcard>> visuals(Tongue lang) =>
    _sets.putIfAbsent(lang, () {
      final seen = {
        for (final list in packs(lang).values)
          for (final c in list) wordKey(c.word),
      };
      final images = _pictures[lang] = <String, String>{};
      final topics = <String, List<Flashcard>>{};
      var i = 0;
      for (final row in visualRows.trim().split('\n')) {
        final p = row.split('|');
        final word = p[3 + lang.index], key = wordKey(word);
        images.putIfAbsent(key, () => p[1]);
        if (!seen.add(key)) continue;
        topics
            .putIfAbsent(p[0], () => [])
            .add(
              Flashcard(
                id: 'visual_${lang.name}_${i++}',
                language: lang,
                word: word,
                meaning: p[2],
                example: '',
              ),
            );
      }
      return topics;
    });
String picture(Flashcard c) {
  visuals(c.language);
  final dict = _pictures[c.language]!;
  return dict[wordKey(c.word)] ??
      dict[wordKey(c.word).replaceFirst(RegExp(r'^(der|die|das) '), '')] ??
      const {
        'su': '💧',
        'elma': '🍎',
        'kitap': '📖',
        'ev': '🏠',
        'kedi': '🐈',
        'ekmek': '🍞',
        'sabah': '🌅',
        'aile': '👪',
        'okumak': '📖',
        'uyumak': '😴',
        'su içmek': '🥛',
        'bilet': '🎫',
        'köprü': '🌉',
        'tren': '🚆',
        'harita': '🗺️',
        'havalimanı': '✈️',
        'valiz': '🧳',
        'yolculuk': '🛫',
        'sokak': '🛣️',
        'beklemek': '⏳',
      }[wordKey(c.meaning)] ??
      '';
}
