import 'package:kelime_kartlari/models/learner.dart';
import 'package:kelime_kartlari/models/tongue.dart';
import 'package:kelime_kartlari/models/flashcard.dart';
import 'package:kelime_kartlari/models/activity.dart';
import 'package:kelime_kartlari/models/card_lookup.dart';
import 'package:kelime_kartlari/data/languages.dart';
import 'package:kelime_kartlari/data/decks.dart';

void main() {
  final ids = <String>{};
  for (final lang in Tongue.values) {
    final d = packs(lang);
    assert(d.length == 6 && d.keys.every(levelNames.containsKey));
    assert(ids.add(lang.document(wordId('restaurant'))));
    assert(lang.owns({'language': lang.name}));
    assert(lang.owns({}) == (lang == Tongue.en));
    assert(Flashcard.fromMap('id', {'language': lang.name}).language == lang);
    final all = d.values.expand((c) => c).toList();
    assert(lang == Tongue.en || all.length == 44);
    for (final list in d.values) {
      for (final card in list) {
        assert(
          card.language == lang &&
              card.example.isNotEmpty &&
              card.meaning.isNotEmpty &&
              card.word.isNotEmpty,
        );
        assert(choices(card, list).length == 4);
        assert(ids.add(card.id));
      }
    }
    // ignore: avoid_print
    print('${lang.title} • ${all.length} kart');
  }
  assert(Flashcard.fromMap('old', {}).language == Tongue.en);
  assert(Tongue.en.document(wordId('Sun')) == wordId('sun'));
  assert(Tongue.en.scope('uid') == 'uid');
  assert(Tongue.values.map((e) => e.scope('uid')).toSet().length == 5);

  final original = const Learner(name: 'Ada', goal: 15, level: 'B2').encode();
  assert(languageProfile(original, 'ko').level == 'A1');
  final next = saveLanguageProfile(
    original,
    'ko',
    const Learner(avatar: 3, name: 'Ece', level: 'A2', goal: 5),
  );
  assert(
    languageProfile(next, 'en').level == 'B2' &&
        languageProfile(next, 'en').goal == 15,
  );
  assert(languageProfile(next, 'fr').avatar == 3);
  final last = saveLanguageProfile(
    next,
    'en',
    const Learner(name: 'Aylin', level: 'C1'),
  );
  assert(
    languageProfile(last, 'ko').level == 'A2' &&
        languageProfile(last, 'ko').goal == 5,
  );
  assert(languageProfile(last, 'ko').name == 'Aylin');
}
