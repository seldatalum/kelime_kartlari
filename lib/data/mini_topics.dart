import 'package:flutter/material.dart';
import '../models/grammar_topic.dart';
import '../models/tongue.dart';

List<GrammarTopic> miniTopics(Tongue lang) {
  final rows = switch (lang) {
    Tongue.de => [
      (
        'İsim ve artikel',
        'İsmi artikeliyle öğren. Almancada isimler büyük harfle başlar.',
        'der Apfel • elma',
        'die Katze • kedi',
        'das Haus • ev',
      ),
      (
        'Cümlede fiil',
        'Düz cümlede çekimli fiil ikinci ögedir. Zamanı başa alırsan özne fiilden sonra gelebilir.',
        'Ich lese heute. • Bugün okuyorum.',
        'Heute lese ich. • Bugün okuyorum.',
        'Morgen kommt der Zug. • Tren yarın geliyor.',
      ),
      (
        'Çoğul',
        'Yalın hâlde belirli çoğul artikel die olur. Çoğul biçimini kelimeyle birlikte ezberle.',
        'das Buch → die Bücher',
        'der Apfel → die Äpfel',
        'die Katze → die Katzen',
      ),
    ],
    Tongue.es => [
      (
        'İsim ve artikel',
        'Tekil isimlerde eril için el, dişil için genellikle la kullanılır.',
        'el libro • kitap',
        'la casa • ev',
        'el mapa • harita',
      ),
      (
        'Ser ve estar',
        'Kimlik için ser, bir kişinin bulunduğu yeri veya o anki durumunu anlatmak için estar kullan.',
        'Soy estudiante. • Öğrenciyim.',
        'Estoy en casa. • Evdeyim.',
        'Estoy bien. • İyiyim.',
      ),
      (
        'Sıfat uyumu',
        'Birçok sıfat ismin cinsiyetine ve sayısına göre değişir.',
        'un gato negro • siyah bir kedi',
        'una casa negra • siyah bir ev',
        'dos gatos negros • iki siyah kedi',
      ),
    ],
    Tongue.fr => [
      (
        'İsim ve artikel',
        'Tekil belirli artikeller le ve la, sesli harf önünde genellikle l’ olur.',
        'le pain • ekmek',
        'la pomme • elma',
        'l’eau • su',
      ),
      (
        'Olumsuz cümle',
        'Yazı dilinde çekimli fiilin çevresine ne ve pas getir. Sesli harften önce ne kısalır.',
        'Je lis. • Okuyorum.',
        'Je ne lis pas. • Okumuyorum.',
        'Je n’aime pas ça. • Bunu sevmiyorum.',
      ),
      (
        'Sahiplik',
        'Mon, ma ve mes seçimi sahip olunan isme bağlıdır.',
        'mon livre • kitabım',
        'ma maison • evim',
        'mes livres • kitaplarım',
      ),
    ],
    Tongue.ko => [
      (
        'Hangıl heceleri',
        'Harfler hece blokları oluşturur. Hece başındaki ㅇ sessizdir.',
        'ㅁ + ㅜ + ㄹ → 물 • su',
        'ㅈ + ㅣ + ㅂ → 집 • ev',
        'ㅇ + ㅏ → 아 • a',
      ),
      (
        'Nesne ekleri',
        'Ünsüzle biten nesneye 을, ünlüyle bitene 를 ekle.',
        '책을 읽어요. • Kitap okuyorum.',
        '사과를 먹어요. • Elma yiyorum.',
        '물을 마셔요. • Su içiyorum.',
      ),
      (
        'Sözlükten konuşmaya',
        'Fiilleri kartlarda sözlük biçimiyle öğren. Kibar konuşmada sonları değişir.',
        '자다 → 자요 • uyumak',
        '읽다 → 읽어요 • okumak',
        '공부하다 → 공부해요 • ders çalışmak',
      ),
    ],
    Tongue.en => <(String, String, String, String, String)>[],
  };
  return [
    for (final (i, r) in rows.indexed)
      GrammarTopic(
        id: 'mini_${lang.name}_$i',
        title: r.$1,
        subtitle: r.$3,
        icon: Icons.auto_stories_outlined,
        accent: const Color(0xff09705a),
        sections: [
          TopicSection(
            heading: 'Nasıl kullanılır?',
            explanation: r.$2,
            examples: [r.$3, r.$4, r.$5],
          ),
        ],
      ),
  ];
}
