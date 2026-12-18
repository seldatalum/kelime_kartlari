import 'package:flutter_test/flutter_test.dart';
import 'package:kelime_kartlari/services/examples.dart';
import 'package:kelime_kartlari/models/tongue.dart';

void main() {
  test('App Check beklemesi ile model hatası ayrılır', () {
    expect(
      explainFailure(const ExampleFailure('CHECK_WAIT')),
      startsWith('[CHECK_WAIT]'),
    );
    expect(explainFailure(const ExampleFailure('WAIT')), startsWith('[WAIT]'));
    expect(
      explainFailure(const ExampleFailure('CHECK_ACCESS')),
      contains('App Check'),
    );
  });
  test('Çevrimdışı örnek başka dile karışmaz', () {
    expect(savedExample('resilience'), contains('resilience'));
    expect(savedExample('resilience', Tongue.fr), isNull);
  });
}
