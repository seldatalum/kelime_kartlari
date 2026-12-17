import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../services/flashcard_service.dart';

class AddCardSheet extends StatefulWidget {
  final FlashcardService flashcardService;
  final Flashcard? existingCard;

  const AddCardSheet({
    super.key,
    required this.flashcardService,
    this.existingCard,
  });

  @override
  State<AddCardSheet> createState() => _AddCardSheetState();
}

class _AddCardSheetState extends State<AddCardSheet> {
  late final TextEditingController _wordController;
  late final TextEditingController _meaningController;
  late final TextEditingController _exampleController;
  bool _saving = false;

  bool get _isEditing => widget.existingCard != null;

  @override
  void initState() {
    super.initState();
    _wordController = TextEditingController(
      text: widget.existingCard?.word ?? '',
    );
    _meaningController = TextEditingController(
      text: widget.existingCard?.meaning ?? '',
    );
    _exampleController = TextEditingController(
      text: widget.existingCard?.example ?? '',
    );
  }

  @override
  void dispose() {
    _wordController.dispose();
    _meaningController.dispose();
    _exampleController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final word = _wordController.text.trim();
    final meaning = _meaningController.text.trim();
    final example = _exampleController.text.trim();
    if (word.isEmpty || meaning.isEmpty) return;

    setState(() => _saving = true);
    if (_isEditing) {
      await widget.flashcardService.updateCard(
        id: widget.existingCard!.id,
        word: word,
        meaning: meaning,
        example: example,
      );
    } else {
      await widget.flashcardService.addCard(
        word: word,
        meaning: meaning,
        example: example,
      );
    }
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        decoration: const BoxDecoration(
          color: Color(0xFFF7F4E9),
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _isEditing ? 'Kartı Düzenle' : 'Yeni Kart',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _wordController,
              decoration: const InputDecoration(
                labelText: 'Kelime',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _meaningController,
              decoration: const InputDecoration(
                labelText: 'Anlamı',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _exampleController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Örnek Cümle',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: _saving ? null : _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB33A3A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: _saving
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(_isEditing ? 'Güncelle' : 'Karta İşle'),
            ),
          ],
        ),
      ),
    );
  }
}
