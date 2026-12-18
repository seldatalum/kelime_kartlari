import '../models/tongue.dart';
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

class Speak extends StatelessWidget {
  final String text;
  final Tongue language;
  const Speak(this.text, {this.language = Tongue.en, super.key});

  static final _tts = FlutterTts();
  static int _request = 0;
  static Timer? _startTimer;
  static WeakReference<ScaffoldMessengerState>? _messenger;

  static void _report(String message) {
    _startTimer?.cancel();
    debugPrint('[Remlingo TTS] $message');
    final messenger = _messenger?.target;
    if (messenger == null || !messenger.mounted) return;
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  static void _onStart() {
    _startTimer?.cancel();
    debugPrint('[Remlingo TTS] Konuşma başladı.');
  }

  Future<void> _configure(String phrase, bool slow, int id) async {
    final ios = !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
    await _tts.stop();
    if (id != _request) return;
    if (ios) {
      final category = await _tts.setIosAudioCategory(
        IosTextToSpeechAudioCategory.playback,
        const [IosTextToSpeechAudioCategoryOptions.mixWithOthers],
        IosTextToSpeechAudioMode.defaultMode,
      );
      if (category != 1) {
        throw StateError('iOS ses kategorisi ayarlanamadı.');
      }
      if (await _tts.setSharedInstance(true) != 1) {
        throw StateError('iOS ses oturumu açılamadı.');
      }
    }
    var locale = language.locale;
    if (await _tts.setLanguage(locale) == 0) {
      locale = language == Tongue.en ? 'en-GB' : language.name;
      if (await _tts.setLanguage(locale) == 0) {
        if (id == _request) {
          _report(
            '${language.title} ses bulunamadı. Cihaza ${language.title} konuşma sesi ekle.',
          );
        }
        return;
      }
    }
    if (id != _request) return;
    await _tts.setVolume(1.0);
    await _tts.setSpeechRate(slow ? 0.32 : 0.48);
    if (id != _request) return;
    debugPrint('[Remlingo TTS] Dil $locale • iOS playback $ios • yavaş $slow');
    if (ios) {
      _startTimer = Timer(const Duration(seconds: 6), () {
        if (id == _request) {
          _report(
            'Konuşma başlamadı. ${language.title} sesin yüklü olduğunu kontrol et.',
          );
        }
      });
    }
    final result = await _tts.speak(phrase);
    if (id == _request && (result == 0 || result == false)) {
      throw StateError('Konuşma isteği reddedildi.');
    }
  }

  Future<void> play(BuildContext context, bool slow) async {
    final phrase = text.trim();
    if (phrase.isEmpty) return;
    final id = ++_request;
    _startTimer?.cancel();
    _messenger = WeakReference(ScaffoldMessenger.of(context));
    try {
      _tts.setStartHandler(_onStart);
      _tts.setErrorHandler((error) {
        debugPrint('[Remlingo TTS] Motor hatası: $error');
        _report(
          'Ses motoru hata verdi. ${language.title} ses ayarını kontrol et.',
        );
      });
      await _configure(phrase, slow, id).timeout(const Duration(seconds: 12));
    } catch (error) {
      if (id != _request) return;
      debugPrint('[Remlingo TTS] $error');
      _report(
        error is MissingPluginException
            ? 'Ses eklentisi yüklenmedi. Uygulamayı durdurup flutter run ile yeniden başlat.'
            : error is StateError
            ? error.message
            : 'Ses başlatılamadı. Terminaldeki Remlingo TTS satırlarını kontrol et.',
      );
      _request++;
    }
  }

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: 'Dinle • Yavaş dinlemek için basılı tut',
    onPressed: () => play(context, false),
    onLongPress: () => play(context, true),
    icon: const Icon(Icons.volume_up_rounded, color: Color(0xff09705a)),
  );
}
