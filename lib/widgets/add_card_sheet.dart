import '../services/examples.dart';
import '../data/decks.dart';
import 'speak.dart';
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
  String? error;
  bool generating = false;
  String level = 'B1';

  Future<void> suggest() async {
    final word = _wordController.text.trim(),
        meaning = _meaningController.text.trim();
    final existing = found;
    if (existing != null) {
      openExisting(existing);
      return;
    }
    if (word.isEmpty ||
        meaning.isEmpty ||
        word.length > 80 ||
        meaning.length > 180) {
      setState(() => error = 'Kısa bir kelime ve Türkçe anlamını gir.');
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      generating = true;
      error = null;
    });
    try {
      String sentence;
      bool local = false;
      String? detail;
      try {
        sentence = await generateExample(
          word,
          meaning,
          level,
          widget.flashcardService.language,
        );
      } catch (failure) {
        detail = explainFailure(failure);
        final example = savedExample(word, widget.flashcardService.language);
        if (example == null) rethrow;
        sentence = example;
        local = true;
      }
      if (!mounted) return;
      final use = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(local ? 'Hazır örnek' : 'Yapay zekâ önerisi'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (local)
                  Text('$detail\nAşağıdaki cümle hazır örneklerden alındı.'),
                const SizedBox(height: 10),
                Text(sentence),
                Speak(sentence, language: widget.flashcardService.language),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Vazgeç'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Cümleyi kullan'),
            ),
          ],
        ),
      );
      if (mounted &&
          use == true &&
          _wordController.text.trim() == word &&
          _meaningController.text.trim() == meaning) {
        _exampleController.text = sentence;
      }
    } catch (failure) {
      if (mounted) setState(() => error = explainFailure(failure));
    } finally {
      if (mounted) setState(() => generating = false);
    }
  }

  bool _saving = false;
  Flashcard? duplicate;
  Flashcard? get found => widget.flashcardService.existing(
    _wordController.text,
    exceptId: widget.existingCard?.id,
  );
  void openExisting(Flashcard c) {
    FocusScope.of(context).unfocus();
    setState(() {
      duplicate = c;
      _saving = false;
      error = null;
    });
  }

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
    final existing = found;
    if (existing != null) {
      openExisting(existing);
      return;
    }
    if (word.isEmpty || meaning.isEmpty) {
      setState(() => error = 'Kelime ve anlam alanlarını doldur.');
      return;
    }
    try {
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
    } on DuplicateWord catch (e) {
      if (mounted) openExisting(e.card);
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          error = 'Kart kaydedilemedi. Tekrar dene.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final card = duplicate;
    if (card != null) {
      return ExistingCard(
        card,
        widget.flashcardService,
        onBack: () => setState(() => duplicate = null),
      );
    }
    final existing = found;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          decoration: const BoxDecoration(
            color: Color(0xFFFFFFFF),
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _isEditing ? 'Kartı Düzenle' : 'Yeni Kart',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _wordController,
                readOnly: generating || _saving,
                onChanged: (_) => setState(() => error = null),
                onSubmitted: (_) {
                  final c = found;
                  if (c != null) openExisting(c);
                },
                decoration: InputDecoration(
                  labelText: '${widget.flashcardService.language.title} kelime',
                  border: OutlineInputBorder(),
                ),
              ),
              if (existing != null)
                ListTile(
                  tileColor: const Color(0xffdcf3e6),
                  title: const Text('Bu kelime zaten var'),
                  subtitle: Text(
                    existing.meaning,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: const Icon(Icons.arrow_forward_rounded),
                  onTap: () => openExisting(existing),
                ),
              const SizedBox(height: 12),
              TextField(
                controller: _meaningController,
                decoration: const InputDecoration(
                  labelText: 'Türkçe anlamı',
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
              Wrap(
                spacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  DropdownButton<String>(
                    value: level,
                    items: [
                      for (final l in levelNames.keys)
                        DropdownMenuItem(value: l, child: Text(l)),
                    ],
                    onChanged: generating
                        ? null
                        : (v) => setState(() => level = v!),
                  ),
                  TextButton.icon(
                    onPressed: generating || _saving ? null : suggest,
                    icon: const Icon(Icons.auto_awesome),
                    label: Text(
                      generating
                          ? 'Hazırlanıyor…'
                          : 'Yapay zekâ ile örnek üret',
                    ),
                  ),
                ],
              ),
              const Text(
                'Üret dediğinde dil, kelime, anlam ve seviye Gemini’ye gönderilir. Özel bilgi girme.',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 12),
              if (error != null)
                Text(error!, style: const TextStyle(color: Colors.red)),
              ElevatedButton(
                onPressed: _saving || generating ? null : _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF09705A),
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
                    : Text(
                        existing != null
                            ? 'Mevcut kartı aç'
                            : _isEditing
                            ? 'Güncelle'
                            : 'Kaydet',
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ExistingCard extends StatefulWidget {
  final Flashcard card;
  final FlashcardService service;
  final VoidCallback? onBack;
  const ExistingCard(this.card, this.service, {super.key, this.onBack});
  @override
  State<ExistingCard> createState() => _ExistingCardState();
}

class _ExistingCardState extends State<ExistingCard> {
  bool editing = false;
  @override
  Widget build(BuildContext context) {
    final c = widget.card;
    if (editing) {
      return AddCardSheet(flashcardService: widget.service, existingCard: c);
    }
    return SafeArea(
      child: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
          ),
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.bookmark_added_rounded,
                    color: Color(0xff09705a),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Bu kelime zaten var',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Kapat',
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xffe0f4ea),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text(
                      c.word,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xff103f36),
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Speak(c.word, language: c.language),
                    Text(
                      c.meaning,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20),
                    ),
                    if (c.example.isNotEmpty) ...[
                      const Divider(height: 30),
                      Text(
                        c.example,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 16,
                        ),
                      ),
                      Speak(c.example, language: c.language),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 18),
              FilledButton.icon(
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => setState(() => editing = true),
                label: const Text('Bu kartı düzenle'),
              ),
              if (widget.onBack != null)
                TextButton(
                  onPressed: widget.onBack,
                  child: const Text('Taslağıma dön'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
