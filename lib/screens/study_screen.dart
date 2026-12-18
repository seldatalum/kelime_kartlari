import '../data/visual.dart';
import '../models/daily.dart';
import "../widgets/speak.dart";
import 'package:flutter/material.dart';

import '../models/flashcard.dart';
import '../models/review.dart';

class StudyScreen extends StatefulWidget {
  final List<Flashcard> cards;
  final RoundKind kind;
  final Future<void> Function(Flashcard, bool) save;
  const StudyScreen({
    super.key,
    this.kind = RoundKind.scheduled,
    required this.cards,
    required this.save,
  });

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  late List<Flashcard> deck = widget.cards;
  final missed = <Flashcard>[];
  int index = 0;
  bool revealed = false;
  bool saving = false;
  bool failed = false;

  Future<void> rate(bool known) async {
    if (saving || !revealed) return;
    final card = deck[index];
    setState(() {
      saving = true;
      failed = false;
    });
    try {
      await widget.save(card, known);
      if (!mounted) return;
      setState(() {
        if (!known) {
          missed.add(
            Flashcard(
              id: card.id,
              language: card.language,
              word: card.word,
              meaning: card.meaning,
              example: card.example,
            ),
          );
        }
        index++;
        revealed = false;
      });
    } catch (_) {
      if (mounted) setState(() => failed = true);
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final done = index == deck.length;
    final card = done ? null : deck[index];
    return Scaffold(
      appBar: AppBar(
        title: Text(
          done
              ? 'Tur özeti'
              : switch (widget.kind) {
                  RoundKind.daily => 'Günün kelimeleri',
                  RoundKind.retry => 'Tekrar gerekenler',
                  RoundKind.scheduled => 'Planlı tekrar',
                },
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (card == null) ...[
                    Image.asset('assets/icon/app_icon.png', height: 100),
                    const SizedBox(height: 20),
                    Text(
                      '${deck.length - missed.length} / ${deck.length} hatırladın',
                      style: Theme.of(context).textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 14),
                    if (missed.isNotEmpty) ...[
                      Text(
                        missed.map((c) => c.word).join('  •  '),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      if (widget.kind == RoundKind.daily)
                        const Text(
                          'Bu kelimeleri Kartlar → Tekrar gerekenler bölümüne ekledik.',
                          textAlign: TextAlign.center,
                        )
                      else
                        FilledButton(
                          onPressed: () => setState(() {
                            deck = missed.toList()..shuffle();
                            missed.clear();
                            index = 0;
                          }),
                          child: const Text('Zorlandıklarımı tekrarla'),
                        ),
                    ],
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Kartlarıma dön'),
                    ),
                  ] else ...[
                    Text(
                      'KART  ${index + 1} / ${deck.length}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.3,
                      ),
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: index / deck.length,
                      minHeight: 7,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 42,
                        horizontal: 20,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: const Color(0xffdce7e3)),
                      ),
                      child: Column(
                        children: [
                          Text(
                            card.language.title,
                            style: const TextStyle(
                              color: Color(0xff09705a),
                              letterSpacing: 2,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            card.word,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Speak(card.word, language: card.language),
                          if (revealed) ...[
                            const Divider(height: 44),
                            if (picture(card).isNotEmpty)
                              Text(
                                picture(card),
                                style: const TextStyle(fontSize: 46),
                              ),
                            Text(
                              card.meaning,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 23,
                                color: Color(0xff09705a),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            if (card.example.isNotEmpty)
                              Speak(card.example, language: card.language),
                            if (card.example.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 16),
                                child: Text(
                                  card.example,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                          ] else
                            const Padding(
                              padding: EdgeInsets.only(top: 22),
                              child: Text(
                                'Türkçesini hatırlıyor musun?',
                                textAlign: TextAlign.center,
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    if (!revealed)
                      FilledButton(
                        onPressed: () => setState(() => revealed = true),
                        child: const Text('Anlamı göster'),
                      )
                    else if (saving)
                      const Center(child: CircularProgressIndicator())
                    else ...[
                      if (failed)
                        const Text(
                          'Kaydedilemedi. Bağlantını kontrol edip tekrar dene.',
                        ),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => rate(false),
                              child: Text(
                                widget.kind == RoundKind.scheduled
                                    ? 'Tekrar\n10 dk'
                                    : 'Bilemedim',
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: FilledButton(
                              onPressed: () => rate(true),
                              child: Text(
                                widget.kind != RoundKind.scheduled
                                    ? 'Bildim'
                                    : 'Bildim\n${intervals[card.stage.clamp(0, intervals.length - 1)]} gün',
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
