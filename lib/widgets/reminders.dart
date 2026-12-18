import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/alerts.dart';
import '../models/flashcard.dart';
import '../models/tongue.dart';
import '../services/journal.dart';

const _channel = MethodChannel('remlingo/reminders');
bool get _ios => !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
Future<void> _send(Tongue lang, List<DateTime> dates) async {
  if (!_ios) return;
  final ok = await _channel.invokeMethod<bool>('plan', {
    'code': lang.name,
    'title': lang.title,
    'dates': dates.map((d) => d.millisecondsSinceEpoch).toList(),
  });
  if (ok != true) throw StateError('notification');
}

Future<void> clearAlerts() async {
  for (final lang in Tongue.values) {
    try {
      await _send(lang, []);
    } catch (_) {}
  }
}

class ReminderTile extends StatefulWidget {
  final Journal journal;
  final List<Flashcard> own;
  final int missed;
  final Tongue language;
  const ReminderTile({
    super.key,
    required this.journal,
    required this.own,
    required this.missed,
    required this.language,
  });
  @override
  State<ReminderTile> createState() => _ReminderTileState();
}

class _ReminderTileState extends State<ReminderTile> {
  String get key => '${widget.journal.key}.alerts';
  int? minute;
  String? last;
  bool failed = false, busy = false;
  List<DateTime> get dates =>
      reminderDates(DateTime.now(), widget.own, widget.missed, minute ?? 1140);
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    try {
      final v = await SharedPreferencesAsync().getInt(key);
      if (!mounted) return;
      setState(() => minute = v);
      if (v != null) sync();
    } catch (_) {
      if (mounted) setState(() => failed = true);
    }
  }

  @override
  void didUpdateWidget(ReminderTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (minute != null) sync();
  }

  Future<void> sync() async {
    final list = minute == null ? <DateTime>[] : dates;
    final stamp = list.toString();
    if (last == stamp) return;
    last = stamp;
    try {
      await _send(widget.language, list);
      if (mounted && failed) setState(() => failed = false);
    } catch (_) {
      if (mounted) setState(() => failed = true);
    }
  }

  Future<void> change(bool enabled) async {
    if (busy) return;
    setState(() => busy = true);
    try {
      final prefs = SharedPreferencesAsync();
      if (enabled) {
        final time = await showTimePicker(
          context: context,
          initialTime: TimeOfDay(
            hour: (minute ?? 1140) ~/ 60,
            minute: (minute ?? 1140) % 60,
          ),
        );
        if (time == null || !mounted) return;
        if (await _channel.invokeMethod<bool>('allow') != true) {
          if (mounted)
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Ayarlar → Bildirimler → Remlingo bölümünden izin ver.',
                ),
              ),
            );
          return;
        }
        if (!mounted) return;
        final value = time.hour * 60 + time.minute;
        await prefs.setInt(key, value);
        if (!mounted) return;
        setState(() => minute = value);
      } else {
        await prefs.remove(key);
        if (!mounted) return;
        setState(() => minute = null);
      }
      last = null;
      await sync();
    } catch (_) {
      if (mounted) setState(() => failed = true);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = dates;
    final at = TimeOfDay(
      hour: (minute ?? 1140) ~/ 60,
      minute: (minute ?? 1140) % 60,
    ).format(context);
    final message = list.isEmpty
        ? 'Henüz planlı tekrar yok.'
        : 'Sıradaki tekrar • ${list.first.day}.${list.first.month} • $at';
    if (!_ios)
      return list.isEmpty
          ? const SizedBox.shrink()
          : ListTile(leading: const Icon(Icons.event), title: Text(message));
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.notifications_none_rounded),
      title: Text(
        minute == null ? 'Tekrar hatırlatıcısı' : 'Tekrar saati • $at',
      ),
      subtitle: Text(
        failed
            ? 'Bildirim ayarlanamadı. Tekrar dene.'
            : minute == null
            ? 'Gerektiğinde hatırlat. Saat seçmek için dokun.'
            : message,
      ),
      onTap: busy ? null : () => change(true),
      trailing: Switch(value: minute != null, onChanged: busy ? null : change),
    );
  }
}
