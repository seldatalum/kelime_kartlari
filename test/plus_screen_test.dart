import 'package:kelime_kartlari/services/flashcard_service.dart';
import 'package:kelime_kartlari/models/activity.dart';
import 'package:kelime_kartlari/models/flashcard.dart';
import 'package:kelime_kartlari/models/tongue.dart';
import 'package:kelime_kartlari/screens/flashcards_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kelime_kartlari/models/daily.dart';
import 'package:kelime_kartlari/data/decks.dart';
import 'package:kelime_kartlari/screens/matching.dart';
import 'package:kelime_kartlari/screens/practice.dart';
import 'package:kelime_kartlari/services/journal.dart';

class _Log extends Fake implements Journal {
  final answers = <bool>[];
  @override
  Future<void> add(
    String word,
    bool correct, {
    bool review = false,
    RoundKind? kind,
  }) async {
    answers.add(correct);
  }
}

class _Cards extends Fake implements FlashcardService {
  @override
  Tongue get language => Tongue.en;
  @override
  Stream<List<Flashcard>> watchCards() => Stream.value([]);
}

class _DailyLog extends _Log {
  @override
  final data = Activity();
  @override
  bool get loaded => true;
  @override
  bool get failed => false;
  @override
  String get key => 'test';
  @override
  void addListener(VoidCallback listener) {}
  @override
  void removeListener(VoidCallback listener) {}
}

void main() {
  testWidgets('Tekrar gerekenler yalnızca ilk yanlışları gösterir', (
    tester,
  ) async {
    final log = _DailyLog();
    final now = DateTime.now();
    for (final c in decks['A1']!.take(2)) {
      final ok = c.word != 'apple';
      log.data.record(now, c.word, ok, review: true);
      markAnswer(log.data, now, c.word, ok, RoundKind.daily);
    }
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FlashcardsTab(journal: log, flashcardService: _Cards()),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('Günün turu · 8'), findsOneWidget);
    await tester.tap(find.text('Tekrar gerekenler'));
    await tester.pumpAndSettle();
    expect(find.text('apple'), findsOneWidget);
    expect(find.text('bread'), findsNothing);
    await tester.tap(find.text('apple'));
    await tester.pumpAndSettle();
    expect(find.text('elma'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Eşleşen çiftler kilitlenir', (tester) async {
    final cards = decks['A1']!.take(2).toList();
    final log = _Log();
    await tester.pumpWidget(MaterialApp(home: MatchGame(cards, log)));
    for (final c in cards) {
      await tester.tap(find.text(c.word));
      await tester.pump();
      await tester.tap(find.text(c.meaning));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
    }
    expect(log.answers, [true, true]);
    expect(find.text('Tüm çiftleri buldun!'), findsOneWidget);
  });
  testWidgets('Boşluk doldurma cevabı gizler ve değerlendirir', (tester) async {
    final cards = decks['A1']!.take(1).toList();
    final log = _Log();
    await tester.pumpWidget(
      MaterialApp(home: Quiz(cards, cards, true, log, cloze: true)),
    );
    expect(find.textContaining('_____'), findsOneWidget);
    expect(find.textContaining('apple'), findsNothing);
    await tester.enterText(find.byType(TextField), 'apple');
    await tester.tap(find.text('Kontrol et'));
    await tester.pumpAndSettle();
    expect(log.answers, [true]);
  });
}
