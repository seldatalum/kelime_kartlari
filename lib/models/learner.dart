import 'dart:convert';
import '../data/decks.dart';

const canaries = [
  'Neşeli',
  'Bilgin',
  'Melodi',
  'Astronot',
  'Şampiyon',
  'Ressam',
  'Mezun',
  'Kaşif',
  'Gece kuşu',
];
const dailyGoals = [5, 10, 15, 20, 30, 50];
String learnerKey(String uid) => 'remlingo.profile.v1.$uid';

class Learner {
  final String name, level;
  final int avatar, goal;
  const Learner({
    this.name = '',
    this.avatar = 0,
    this.level = 'B1',
    this.goal = 10,
  });
  String encode() => jsonEncode({
    'name': name,
    'avatar': avatar,
    'level': level,
    'goal': goal,
  });
  factory Learner.decode(String? raw) {
    if (raw == null) return const Learner();
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final avatar = map['avatar'],
          level = map['level'],
          goal = map['goal'],
          name = map['name'];
      return Learner(
        name: name is String ? name.trim() : '',
        avatar: avatar is int && avatar >= 0 && avatar < canaries.length
            ? avatar
            : 0,
        level: level is String && levelNames.containsKey(level) ? level : 'B1',
        goal: goal is int && dailyGoals.contains(goal) ? goal : 10,
      );
    } on FormatException {
      return const Learner();
    } on TypeError {
      return const Learner();
    }
  }
}

Learner languageProfile(String? raw, String code) {
  final base = Learner.decode(raw);
  if (code == 'en') return base;
  Learner local = const Learner(level: 'A1');
  try {
    final settings = jsonDecode(raw ?? '{}')['languages'][code];
    if (settings is Map) local = Learner.decode(jsonEncode(settings));
  } catch (_) {}
  return Learner(
    name: base.name,
    avatar: base.avatar,
    level: local.level,
    goal: local.goal,
  );
}

String saveLanguageProfile(String? raw, String code, Learner value) {
  final base = Learner.decode(raw);
  final output = jsonDecode(base.encode()) as Map<String, dynamic>;
  final languages = <String, dynamic>{};
  try {
    final previous = jsonDecode(raw ?? '{}')['languages'];
    if (previous is Map<String, dynamic>) languages.addAll(previous);
  } catch (_) {}
  output['name'] = value.name;
  output['avatar'] = value.avatar;
  final target = code == 'en'
      ? output
      : (languages[code] = <String, dynamic>{});
  target['level'] = value.level;
  target['goal'] = value.goal;
  output['languages'] = languages;
  return jsonEncode(output);
}
