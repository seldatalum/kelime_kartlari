import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kelime_kartlari/screens/study_screen.dart';
import 'package:kelime_kartlari/models/daily.dart';
import 'package:kelime_kartlari/models/tongue.dart';
import 'package:kelime_kartlari/data/languages.dart';

void main() {
  testWidgets('Günün turunda anlam açılır ve ilk cevap kaydedilir', (
    tester,
  ) async {
    final answers = <bool>[];
    final card = packs(Tongue.de)['A1']!.first;
    await tester.pumpWidget(
      MaterialApp(
        home: StudyScreen(
          cards: [card],
          kind: RoundKind.daily,
          save: (c, ok) async {
            answers.add(ok);
          },
        ),
      ),
    );
    expect(find.text('Almanca'), findsOneWidget);
    await tester.tap(find.text('Anlamı göster'));
    await tester.pumpAndSettle();
    expect(find.text(card.meaning), findsOneWidget);
    await tester.ensureVisible(find.text('Bilemedim'));
    await tester.tap(find.text('Bilemedim'));
    await tester.pumpAndSettle();
    expect(answers, [false]);
    expect(find.textContaining('Tekrar gerekenler'), findsOneWidget);
  });
}
