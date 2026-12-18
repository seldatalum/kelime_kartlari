import '../data/visual.dart';
import 'speak.dart';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/flashcard.dart';

Future<bool> _confirmDelete(BuildContext context, String word) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: const Color(0xFFFFFFFF),
      title: const Text('Kartı sil'),
      content: Text('"$word" kartını silmek istediğine emin misin?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Vazgeç'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: TextButton.styleFrom(foregroundColor: const Color(0xFFB33A3A)),
          child: const Text('Sil'),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

class FlashcardWidget extends StatefulWidget {
  final Flashcard card;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const FlashcardWidget({
    super.key,
    required this.card,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  State<FlashcardWidget> createState() => _FlashcardWidgetState();
}

class _FlashcardWidgetState extends State<FlashcardWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 400),
  );
  bool _showFront = true;

  void _flip() {
    _showFront ? _controller.forward() : _controller.reverse();
    setState(() => _showFront = !_showFront);
  }

  Future<void> _openGoogle() async {
    final query = Uri.encodeComponent('${widget.card.word} meaning');
    await launchUrl(
      Uri.parse('https://www.google.com/search?q=$query'),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _flip,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final angle = _controller.value * pi;
          final isBack = angle > pi / 2;
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: isBack
                ? Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..rotateY(pi),
                    child: _buildBack(),
                  )
                : _buildFront(),
          );
        },
      ),
    );
  }

  Widget _buildFront() {
    final card = widget.card;
    final fresh = card.reviewedMs == 0;
    final ready = card.dueMs <= DateTime.now().millisecondsSinceEpoch;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xffdce7e3)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  fresh
                      ? 'YENİ'
                      : ready
                      ? 'TEKRAR'
                      : card.stage == 0
                      ? 'ZOR'
                      : 'ÇALIŞILDI',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: fresh
                        ? const Color(0xff6554a3)
                        : card.stage == 0
                        ? const Color(0xff9a5000)
                        : const Color(0xff09705a),
                    fontWeight: FontWeight.w800,
                    fontSize: 11,
                    letterSpacing: 1,
                  ),
                ),
              ),
              PopupMenuButton<String>(
                tooltip: 'Kart işlemleri',
                icon: const Icon(Icons.more_horiz_rounded),
                onSelected: (action) async {
                  if (action == 'edit') {
                    widget.onEdit();
                    return;
                  }
                  if (await _confirmDelete(context, card.word) && mounted) {
                    widget.onDelete();
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'edit', child: Text('Düzenle')),
                  PopupMenuItem(value: 'delete', child: Text('Sil')),
                ],
              ),
            ],
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  '${picture(card)} ${card.word}'.trim(),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    color: Color(0xff123d35),
                  ),
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Speak(card.word, language: card.language),
              IconButton(
                tooltip: 'Kartı çevir',
                onPressed: _flip,
                icon: const Icon(Icons.flip_rounded, color: Color(0xff09705a)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBack() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffd9f3e5),
        borderRadius: BorderRadius.circular(22),
      ),
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 4),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    widget.card.meaning,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.card.example,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                tooltip: "Google'da ara",
                onPressed: _openGoogle,
                icon: const Icon(Icons.open_in_new, size: 19),
              ),
              IconButton(
                tooltip: 'Düzenle',
                onPressed: widget.onEdit,
                icon: const Icon(Icons.edit_outlined, size: 19),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
