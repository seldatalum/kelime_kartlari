import 'dart:async';

class ResetRequest {
  final Future<String?> Function(String email) send;
  final DateTime Function() now;
  ResetRequest(this.send, {DateTime Function()? clock})
    : now = clock ?? DateTime.now;

  DateTime? _allowedAfter;
  bool sending = false;
  String? acceptedEmail;
  int acceptedCount = 0;

  int get secondsLeft {
    final ms = _allowedAfter?.difference(now()).inMilliseconds ?? 0;
    return ms <= 0 ? 0 : (ms + 999) ~/ 1000;
  }

  Future<String?> submit(String value) async {
    final email = value.trim();
    if (sending) return 'Gönderim sürüyor.';
    if (secondsLeft > 0) {
      return 'Tekrar göndermek için $secondsLeft saniye bekle.';
    }
    if (!RegExp(r'^[^\s@]+@[^\s@.]+(?:\.[^\s@.]+)+$').hasMatch(email)) {
      return 'Geçerli bir e-posta adresi gir.';
    }
    sending = true;
    try {
      final error = await send(email).timeout(const Duration(seconds: 25));
      if (error == null) {
        acceptedEmail = email;
        acceptedCount++;
        _allowedAfter = now().add(const Duration(seconds: 60));
      }
      return error;
    } on TimeoutException {
      _allowedAfter = now().add(const Duration(seconds: 60));
      return 'Gönderim onaylanamadı. Tekrar denemeden önce gelen kutunu kontrol et.';
    } catch (_) {
      return 'İstek gönderilemedi. Bağlantını kontrol edip tekrar dene.';
    } finally {
      sending = false;
    }
  }
}
