import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kelime_kartlari/models/learner.dart';
import 'package:kelime_kartlari/screens/profile_screen.dart';
import 'package:kelime_kartlari/widgets/canary.dart';

void main() {
  testWidgets('Profil düzenleyicisi seçilen tercihleri kaydeder', (
    tester,
  ) async {
    Learner? saved;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) => ProfileEditor(
                  profile: const Learner(),
                  defaultName: 'Selda',
                  save: (value) async {
                    saved = value;
                  },
                ),
              ),
              child: const Text('Düzenle'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Düzenle'));
    await tester.pumpAndSettle();
    expect(find.byType(Canary), findsNWidgets(9));
    await tester.tap(find.byType(Canary).at(4));
    await tester.pump();
    expect(find.text('Şampiyon'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Selda');
    for (final label in ['20', 'B2', 'Kaydet']) {
      final item = find.text(label);
      await tester.ensureVisible(item);
      await tester.pumpAndSettle();
      await tester.tap(item);
      await tester.pumpAndSettle();
    }
    expect(saved?.name, 'Selda');
    expect(saved?.goal, 20);
    expect(saved?.level, 'B2');
    expect(saved?.avatar, 4);
  });
}
