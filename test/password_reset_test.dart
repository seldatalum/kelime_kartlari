import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kelime_kartlari/models/reset_request.dart';
import 'package:kelime_kartlari/widgets/password_reset_sheet.dart';

void main() {
  testWidgets('Sıfırlama formu adresi korur ve ikinci gönderimi sınırlar', (
    tester,
  ) async {
    final calls = <String>[];
    final flow = ResetRequest((s) async {
      calls.add(s);
      return null;
    }, clock: () => DateTime(2026));
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PasswordResetSheet(email: 'demo@example.com', request: flow),
        ),
      ),
    );
    expect(find.text('demo@example.com'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'abc');
    await tester.tap(find.text('Sıfırlama bağlantısı gönder'));
    await tester.pumpAndSettle();
    expect(calls, isEmpty);
    expect(find.text('Geçerli bir e-posta adresi gir.'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'demo@example.com');
    await tester.tap(find.text('Sıfırlama bağlantısı gönder'));
    await tester.pumpAndSettle();
    expect(calls, ['demo@example.com']);
    expect(find.text('Gelen kutunu kontrol et'), findsOneWidget);
    expect(
      tester
          .widget<TextButton>(
            find.widgetWithText(TextButton, 'Tekrar gönder (60 sn)'),
          )
          .onPressed,
      isNull,
    );
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
