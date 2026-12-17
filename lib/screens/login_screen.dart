import '../models/reset_request.dart';
import '../widgets/password_reset_sheet.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _authService = AuthService();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isRegister = false;
  bool hidden = true;
  bool _loading = false;
  String? _error;

  late final _reset = ResetRequest(_authService.resetPassword);

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _forgot() async {
    FocusScope.of(context).unfocus();
    final previous = _reset.acceptedCount;
    setState(() => _error = null);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (_) => PasswordResetSheet(
        email: _emailController.text.trim(),
        request: _reset,
      ),
    );
    if (!mounted) return;
    if (_reset.acceptedEmail != null && _reset.acceptedCount != previous) {
      _emailController.text = _reset.acceptedEmail!;
      _passwordController.clear();
      setState(() => hidden = true);
    }
  }

  Future<void> _submit() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    if (email.isEmpty || password.isEmpty) {
      setState(() => _error = 'E-posta ve şifre gerekli.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    final error = _isRegister
        ? await _authService.register(email, password)
        : await _authService.signIn(email, password);
    if (!mounted) return;
    setState(() {
      _loading = false;
      _error = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset('assets/icon/app_icon.png', height: 104),
                const SizedBox(height: 12),
                const Text(
                  'Remlingo',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 34,
                    letterSpacing: -1.4,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF123D35),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _isRegister ? 'Yeni hesap oluştur' : 'Hesabına giriş yap',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF546963)),
                ),
                const SizedBox(height: 28),
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'E-posta',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _passwordController,
                  obscureText: hidden,
                  onSubmitted: (_) {
                    if (!_loading) _submit();
                  },
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                      tooltip: hidden ? 'Şifreyi göster' : 'Şifreyi gizle',
                      onPressed: () => setState(() => hidden = !hidden),
                      icon: Icon(
                        hidden
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                    ),
                    labelText: 'Şifre',
                    border: OutlineInputBorder(),
                  ),
                ),
                if (!_isRegister)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: _loading ? null : _forgot,
                      child: const Text(
                        'Şifremi unuttum',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                if (_error != null) ...[
                  const SizedBox(height: 12),
                  Text(_error!, style: const TextStyle(color: Colors.red)),
                ],
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: _loading ? null : _submit,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF09705A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: _loading
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(_isRegister ? 'Kayıt Ol' : 'Giriş Yap'),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: _loading
                      ? null
                      : () => setState(() {
                          _isRegister = !_isRegister;
                          _error = null;
                        }),
                  child: Text(
                    _isRegister
                        ? 'Zaten hesabın var mı? Giriş yap'
                        : 'Hesabın yok mu? Kayıt ol',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
