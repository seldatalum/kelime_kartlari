import '../models/activity.dart';
import '../services/journal.dart';
import "dart:async";

import "../models/review.dart";
import "study_screen.dart";

import 'package:flutter/material.dart';

import '../models/flashcard.dart';
import '../services/flashcard_service.dart';
import '../widgets/flashcard_widget.dart';
import '../widgets/add_card_sheet.dart';

enum _ViewMode { grid, list }

class FlashcardsTab extends StatefulWidget {
  final FlashcardService flashcardService;

  final Journal journal;
  const FlashcardsTab({
    required this.journal,
    super.key,
    required this.flashcardService,
  });

  @override
  State<FlashcardsTab> createState() => _FlashcardsTabState();
}

class _FlashcardsTabState extends State<FlashcardsTab> {
  _ViewMode _mode = _ViewMode.grid;
  final _searchController = TextEditingController();
  String _query = '';
  late final Stream<List<Flashcard>> _cardsStream = widget.flashcardService
      .watchCards();

  @override
  void dispose() {
    timer.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _openEdit(Flashcard card) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddCardSheet(
        flashcardService: widget.flashcardService,
        existingCard: card,
      ),
    );
  }

  List<Flashcard> _filter(List<Flashcard> cards) {
    if (_query.trim().isEmpty) return cards;
    final q = _query.trim().toLowerCase();
    return cards
        .where(
          (c) =>
              c.word.toLowerCase().contains(q) ||
              c.meaning.toLowerCase().contains(q),
        )
        .toList();
  }

  late final Timer timer;
  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 30), (_) => setState(() {}));
  }

  void start(List<Flashcard> cards) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => StudyScreen(
          cards: cards.take(10).toList()..shuffle(),
          save: (card, known) async {
            await widget.flashcardService.review(card, known);
            await widget.journal.add(card.word, known, review: true);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.journal,
      builder: (_, child) => StreamBuilder<List<Flashcard>>(
        stream: _cardsStream,
        builder: (context, snap) {
          if (snap.hasError) {
            return const Center(
              child: Text('Kartlar yüklenemedi. Bağlantını kontrol et.'),
            );
          }
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final all = snap.data!;
          final cards = _filter(all);
          final now = DateTime.now();
          final due = dueCards(all, now);
          final count =
              (widget.journal.data.words(now)..addAll(
                    all
                        .where(
                          (c) => DateUtils.isSameDay(
                            now,
                            DateTime.fromMillisecondsSinceEpoch(c.reviewedMs),
                          ),
                        )
                        .map((c) => normalize(c.word)),
                  ))
                  .length;
          final grid = _mode == _ViewMode.grid;
          final searching = _query.trim().isNotEmpty;
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: CustomScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
                    sliver: SliverToBoxAdapter(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (!searching) ...[
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xff103f36),
                                borderRadius: BorderRadius.circular(26),
                              ),
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              'GÜNLÜK HEDEF',
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w800,
                                                letterSpacing: 1.6,
                                                color: Color(0xffbcefd3),
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              '$count / 10 kelime',
                                              style: const TextStyle(
                                                fontSize: 24,
                                                fontWeight: FontWeight.w800,
                                                color: Colors.white,
                                                letterSpacing: -0.6,
                                              ),
                                            ),
                                            const SizedBox(height: 12),
                                            LinearProgressIndicator(
                                              value: (count / 10).clamp(
                                                0.0,
                                                1.0,
                                              ),
                                              backgroundColor: const Color(
                                                0xff39675c,
                                              ),
                                              color: const Color(0xffffd55e),
                                              minHeight: 8,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Transform.rotate(
                                        angle: 0.09,
                                        child: Image.asset(
                                          'assets/icon/app_icon.png',
                                          height: 78,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 18),
                                  if (due.isEmpty)
                                    Text(
                                      all.isEmpty
                                          ? 'Pratik sekmesinden bir deste seç veya kart ekle.'
                                          : 'Şimdilik tüm kartlarını çalıştın.',
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    )
                                  else
                                    FilledButton.icon(
                                      style: FilledButton.styleFrom(
                                        backgroundColor: const Color(
                                          0xffffd55e,
                                        ),
                                        foregroundColor: const Color(
                                          0xff153b32,
                                        ),
                                        minimumSize: const Size(0, 50),
                                      ),
                                      onPressed: () => start(due),
                                      icon: const Icon(
                                        Icons.play_arrow_rounded,
                                      ),
                                      label: Text(
                                        'Turu başlat · ${due.take(10).length} kart',
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                          ],
                          TextField(
                            controller: _searchController,
                            onChanged: (v) => setState(() => _query = v),
                            decoration: InputDecoration(
                              hintText: 'Kelime veya anlam ara',
                              prefixIcon: const Icon(Icons.search_rounded),
                              suffixIcon: _query.isEmpty
                                  ? null
                                  : IconButton(
                                      tooltip: 'Temizle',
                                      icon: const Icon(Icons.close),
                                      onPressed: () {
                                        _searchController.clear();
                                        setState(() => _query = '');
                                      },
                                    ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Kelimelerim · ${cards.length}',
                                  style: const TextStyle(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                              ),
                              for (final mode in _ViewMode.values)
                                IconButton(
                                  tooltip: mode == _ViewMode.grid
                                      ? 'Kartlar'
                                      : 'Liste',
                                  onPressed: () => setState(() => _mode = mode),
                                  color: _mode == mode
                                      ? const Color(0xff09705a)
                                      : const Color(0xff778882),
                                  icon: Icon(
                                    mode == _ViewMode.grid
                                        ? Icons.grid_view_rounded
                                        : Icons.view_list_rounded,
                                  ),
                                ),
                            ],
                          ),
                          if (searching && cards.isEmpty)
                            const Text('Eşleşen kelime bulunamadı.'),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 110),
                    sliver: grid
                        ? SliverGrid.builder(
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount:
                                      MediaQuery.sizeOf(context).width >= 650
                                      ? 3
                                      : 2,
                                  mainAxisExtent: 188,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                ),
                            itemCount: cards.length,
                            itemBuilder: (_, i) => FlashcardWidget(
                              key: ValueKey(cards[i].id),
                              card: cards[i],
                              onDelete: () => widget.flashcardService
                                  .deleteCard(cards[i].id),
                              onEdit: () => _openEdit(cards[i]),
                            ),
                          )
                        : SliverList.separated(
                            itemCount: cards.length,
                            separatorBuilder: (_, i) =>
                                const SizedBox(height: 10),
                            itemBuilder: (_, i) => _WordListTile(
                              key: ValueKey(cards[i].id),
                              card: cards[i],
                              onDelete: () => widget.flashcardService
                                  .deleteCard(cards[i].id),
                              onEdit: () => _openEdit(cards[i]),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WordListTile extends StatelessWidget {
  final Flashcard card;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const _WordListTile({
    super.key,
    required this.card,
    required this.onDelete,
    required this.onEdit,
  });

  Future<void> _confirmAndDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFFFFFFF),
        title: const Text('Kartı sil'),
        content: Text('"${card.word}" kartını silmek istediğine emin misin?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Vazgeç'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFB33A3A),
            ),
            child: const Text('Sil'),
          ),
        ],
      ),
    );
    if (confirmed == true) onDelete();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFDCE7E3)),
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14),
          title: Text(
            card.word,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
          ),
          subtitle: Text(
            card.meaning,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF546963)),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.edit_outlined,
                  size: 18,
                  color: Color(0xFF09705A),
                ),
                onPressed: onEdit,
              ),
              IconButton(
                icon: const Icon(
                  Icons.close,
                  size: 18,
                  color: Color(0xFFB33A3A),
                ),
                onPressed: () => _confirmAndDelete(context),
              ),
            ],
          ),
          children: [
            if (card.example.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
                child: Text(
                  '"${card.example}"',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFF354D48),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
