import 'dart:math';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/flashcard.dart';

Future<bool> _confirmDelete(BuildContext context, String word) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: const Color(0xFFF7F4E9),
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

  BoxDecoration get _cardDecoration => BoxDecoration(
    color: const Color(0xFFF7F4E9),
    borderRadius: BorderRadius.circular(6),
    border: Border.all(color: const Color(0xFFD8CFB8)),
    boxShadow: const [
      BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2)),
    ],
  );

  Widget _buildFront() {
    return Container(
      decoration: _cardDecoration,
      child: Stack(
        children: [
          Positioned(
            top: 2,
            right: 2,
            child: IconButton(
              icon: const Icon(Icons.close, size: 14, color: Color(0xFFB33A3A)),
              onPressed: () async {
                if (await _confirmDelete(context, widget.card.word)) {
                  widget.onDelete();
                }
              },
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 26, minHeight: 26),
              splashRadius: 16,
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.card.word,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2B2A28),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'dokun',
                    style: TextStyle(fontSize: 9, color: Color(0xFF9A9384)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBack() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: _cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ANLAMI',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: Color(0xFFC9A227),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            widget.card.meaning,
            style: const TextStyle(fontSize: 11.5),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          if (widget.card.example.isNotEmpty) ...[
            const SizedBox(height: 6),
            const Text(
              'ÖRNEK',
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: Color(0xFFC9A227),
              ),
            ),
            const SizedBox(height: 3),
            Text(
              '"${widget.card.example}"',
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10.5,
                fontStyle: FontStyle.italic,
                color: Color(0xFF4A4842),
              ),
            ),
          ],
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: _openGoogle,
                  child: const Row(
                    children: [
                      Icon(
                        Icons.open_in_new,
                        size: 11,
                        color: Color(0xFF2C3E50),
                      ),
                      SizedBox(width: 3),
                      Flexible(
                        child: Text(
                          "Google'da ara",
                          style: TextStyle(
                            fontSize: 10,
                            color: Color(0xFF2C3E50),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.edit_outlined,
                  size: 16,
                  color: Color(0xFF2C3E50),
                ),
                onPressed: widget.onEdit,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 26, minHeight: 26),
                splashRadius: 16,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
