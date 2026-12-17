class GeneralNote {
  final String id;
  final String text;

  GeneralNote({required this.id, required this.text});

  factory GeneralNote.fromMap(String id, Map<String, dynamic> map) {
    return GeneralNote(id: id, text: map['text'] ?? '');
  }
}
