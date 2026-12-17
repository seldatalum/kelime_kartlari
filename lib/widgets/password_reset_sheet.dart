import 'dart:async';
import 'package:flutter/material.dart';
import '../models/reset_request.dart';

class PasswordResetSheet extends StatefulWidget {
  final String email;
  final ResetRequest request;
  const PasswordResetSheet({
    super.key,
    required this.email,
    required this.request,
  });
  @override
  State<PasswordResetSheet> createState() => _PasswordResetSheetState();
}

class _PasswordResetSheetState extends State<PasswordResetSheet> {
  late final email = TextEditingController(text: widget.email);
  Timer? timer;
  String? error;
  bool sent = false;
  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    email.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    final request = widget.request;
    if (request.sending || request.secondsLeft > 0) return;
    FocusScope.of(context).unfocus();
    final pending = request.submit(email.text);
    setState(() => error = null);
    final message = await pending;
    if (!mounted) return;
    setState(() {
      error = message;
      if (message == null) sent = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final request = widget.request;
    final wait = request.secondsLeft;
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          22,
          14,
          22,
          22 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: const Color(0xffd9f3e5),
                  child: Icon(
                    sent
                        ? Icons.mark_email_read_outlined
                        : Icons.lock_reset_rounded,
                    color: const Color(0xff09705a),
                    size: 28,
                  ),
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'Kapat',
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              sent ? 'Gelen kutunu kontrol et' : 'Şifreni sıfırla',
              style: const TextStyle(
                color: Color(0xff103f36),
                fontSize: 25,
                letterSpacing: -0.6,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            if (sent) ...[
              SelectableText(
                email.text.trim(),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              const Text(
                'Bu adresle bir hesabın varsa şifre sıfırlama bağlantısı e-postana gönderilecek. Bağlantıyı açıp yeni şifreni belirle. E-postayı bulamazsan spam klasörünü de kontrol et.',
              ),
            ] else ...[
              const Text(
                'Hesabında kullandığın e-posta adresini gir. Yeni şifre belirleyebilmen için sana bir bağlantı gönderelim.',
              ),
              const SizedBox(height: 18),
              TextField(
                controller: email,
                autofocus: widget.email.isEmpty,
                readOnly: request.sending,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                autofillHints: const [AutofillHints.email],
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => submit(),
                decoration: const InputDecoration(
                  labelText: 'E-posta',
                  prefixIcon: Icon(Icons.alternate_email_rounded),
                ),
              ),
            ],
            if (error != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 20),
            if (sent)
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Girişe dön'),
              ),
            if (sent)
              TextButton(
                onPressed: wait > 0 || request.sending ? null : submit,
                child: Text(
                  request.sending
                      ? 'Gönderiliyor…'
                      : wait > 0
                      ? 'Tekrar gönder ($wait sn)'
                      : 'Tekrar gönder',
                ),
              )
            else
              FilledButton(
                onPressed: wait > 0 || request.sending ? null : submit,
                child: Text(
                  request.sending
                      ? 'Gönderiliyor…'
                      : wait > 0
                      ? 'Tekrar gönder ($wait sn)'
                      : 'Sıfırlama bağlantısı gönder',
                ),
              ),
          ],
        ),
      ),
    );
  }
}
