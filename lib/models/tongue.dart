enum Tongue {
  en('İngilizce', 'English', '🇬🇧', 'en-US'),
  de('Almanca', 'Deutsch', '🇩🇪', 'de-DE'),
  es('İspanyolca', 'Español', '🇪🇸', 'es-ES'),
  fr('Fransızca', 'Français', '🇫🇷', 'fr-FR'),
  ko('Korece', '한국어', '🇰🇷', 'ko-KR');

  final String title, native, flag, locale;
  const Tongue(this.title, this.native, this.flag, this.locale);
  static Tongue read(Object? code) =>
      values.firstWhere((t) => t.name == code, orElse: () => en);
  bool owns(Map<String, dynamic> fields) =>
      (fields['language'] ?? 'en') == name;
  String scope(String key) => this == en ? key : '$key.$name';
  String document(String id) => this == en ? id : '${name}_$id';
}
