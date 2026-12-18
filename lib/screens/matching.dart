import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../models/recall.dart';
import '../services/journal.dart';

class MatchGame extends StatefulWidget {
  final List<Flashcard> cards;
  final Journal journal;
  const MatchGame(this.cards, this.journal, {super.key});
  @override
  State<MatchGame> createState() => _MatchGameState();
}

class _MatchGameState extends State<MatchGame> {
  late List<Flashcard> left, right;
  final done = <Flashcard>{};
  Flashcard? a, b;
  int errors = 0;
  @override
  void initState() {
    super.initState();
    reset();
  }

  void reset() {
    left = distinctPairs(widget.cards);
    right = left.toList()..shuffle();
    if (left.length > 1 &&
        left.asMap().entries.every((e) => right[e.key] == e.value)) {
      right.add(right.removeAt(0));
    }
    done.clear();
    errors = 0;
    a = b = null;
  }

  Future<void> choose(Flashcard c, bool source) async {
    if (done.contains(c) || a != null && b != null) return;
    setState(() {
      if (source) {
        a = a == c ? null : c;
      } else {
        b = b == c ? null : c;
      }
    });
    if (a == null || b == null) return;
    final ok = a == b;
    widget.journal.add(a!.word, ok);
    await Future<void>.delayed(Duration(milliseconds: ok ? 350 : 680));
    if (!mounted) return;
    setState(() {
      if (ok) {
        done.add(a!);
      } else {
        errors++;
      }
      a = b = null;
    });
  }

  Widget button(Flashcard c, bool source) {
    final selected = (source ? a : b) == c, locked = done.contains(c);
    final pair = a != null && b != null;
    final color = locked
        ? const Color(0xffdcf5e4)
        : !selected
        ? Colors.white
        : !pair
        ? const Color(0xffffebac)
        : a == b
        ? const Color(0xffb3ebcc)
        : const Color(0xffffd4cf);
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          decoration: BoxDecoration(
            color: color,
            border: Border.all(
              color: locked
                  ? const Color(0xff6bac86)
                  : selected
                  ? const Color(0xff897034)
                  : const Color(0xffdae5e1),
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: TextButton(
            onPressed: locked ? null : () => choose(c, source),
            child: Text(
              '${locked ? "✓ " : ""}${source ? c.word : c.meaning}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xff103f36),
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Eşleştirme')),
    backgroundColor: const Color(0xfff5f8f6),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${done.length} / ${left.length} çift  •  $errors hata',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: left.isEmpty ? 0 : done.length / left.length,
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
          ),
          const SizedBox(height: 20),
          if (left.length < 2)
            const Text('En az iki farklı kelime ve anlam gerekli.')
          else ...[
            Text(
              done.length == left.length
                  ? 'Tüm çiftleri buldun!'
                  : 'Bir kelimeye ve Türkçe karşılığına dokun.',
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < left.length; i++)
              IntrinsicHeight(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 74),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [button(left[i], true), button(right[i], false)],
                  ),
                ),
              ),
            if (done.length == left.length) ...[
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () => setState(reset),
                child: const Text('Yeni tur'),
              ),
            ],
          ],
        ],
      ),
    ),
  );
}
