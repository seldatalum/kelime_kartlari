import 'dart:async';
import 'package:kelime_kartlari/models/reset_request.dart';

Future<void> main() async {
  var clock = DateTime(2026, 12, 17);
  final calls = <String>[];
  final wait = Completer<String?>();
  final flow = ResetRequest((email) {
    calls.add(email);
    return wait.future;
  }, clock: () => clock);
  for (final invalid in ['', 'name', 'a@', 'a @example.com', 'a@b..com']) {
    final msg = await flow.submit(invalid);
    assert(msg != null && calls.isEmpty);
  }
  final first = flow.submit('  person+test@example.com ');
  final second = await flow.submit('person@example.com');
  assert(second != null && calls.length == 1 && flow.sending);
  wait.complete(null);
  final result = await first;
  assert(
    result == null &&
        flow.acceptedEmail == 'person+test@example.com' &&
        flow.secondsLeft == 60 &&
        !flow.sending,
  );
  clock = clock.add(const Duration(seconds: 59));
  final early = await flow.submit('person@example.com');
  assert(early != null && calls.length == 1 && flow.secondsLeft == 1);
  clock = clock.add(const Duration(seconds: 1));
  final retry = await flow.submit('person@example.com');
  assert(retry == null && calls.length == 2 && flow.acceptedCount == 2);
  final failure = ResetRequest((_) async => throw Exception('network'));
  final error = await failure.submit('person@example.com');
  assert(error != null && !failure.sending && failure.acceptedEmail == null);
  final timeout = ResetRequest((_) async => throw TimeoutException('timeout'));
  final delayed = await timeout.submit('person@example.com');
  assert(
    delayed != null && timeout.secondsLeft > 0 && timeout.acceptedCount == 0,
  );
}
