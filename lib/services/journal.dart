import '../models/recall.dart';
import '../models/daily.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/activity.dart';

class Journal extends ChangeNotifier {
  final String key;
  Activity data = Activity();
  bool failed = false, loaded = false;
  late Future<void> _queue;
  bool _closed = false;
  Journal(String uid) : key = 'remlingo.v2.$uid' {
    _queue = _load();
  }
  Future<void> _load() async {
    try {
      data = Activity(await SharedPreferencesAsync().getString(key));
    } catch (_) {
      failed = true;
    }
    loaded = true;
    if (!_closed) notifyListeners();
  }

  Future<void> add(
    String word,
    bool correct, {
    bool review = false,
    RoundKind? kind,
  }) {
    final now = DateTime.now();
    return _queue = _queue.then((_) async {
      data.record(now, word, correct, review: review);
      recordMistake(data, now, word, correct);
      if (kind != null) markAnswer(data, now, word, correct, kind);
      try {
        await SharedPreferencesAsync().setString(key, data.encode());
        failed = false;
      } catch (_) {
        failed = true;
      }
      if (!_closed) notifyListeners();
    });
  }

  @override
  void dispose() {
    _closed = true;
    super.dispose();
  }
}
