import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kelime_kartlari/models/flashcard.dart';
import 'package:kelime_kartlari/screens/study_screen.dart';

void main() {
  testWidgets('Anlamı aç, zor kartı tekrar çalış ve turu bitir', (
    tester,
  ) async {
    final answers = <bool>[];
    await tester.pumpWidget(
      MaterialApp(
        home: StudyScreen(
          cards: const [
            Flashcard(
              id: '1',
              word: 'effort',
              meaning: 'çaba',
              example: 'It takes effort.',
            ),
          ],
          save: (card, known) async {
            answers.add(known);
          },
        ),
      ),
    );
    expect(find.text('çaba'), findsNothing);
    Future<void> press(String text) async {
      await tester.tap(find.textContaining(text));
      await tester.pumpAndSettle();
    }

    await press('Anlamı göster');
    expect(find.text('çaba'), findsOneWidget);
    await press('Tekrar');
    await press('Zorlandıklarımı tekrarla');
    await press('Anlamı göster');
    await press('Bildim');
    expect(answers, [false, true]);
    expect(find.text('1 / 1 hatırladın'), findsOneWidget);
  });
}
