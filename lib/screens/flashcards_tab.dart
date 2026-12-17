import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../services/flashcard_service.dart';
import '../widgets/flashcard_widget.dart';
import '../widgets/add_card_sheet.dart';

enum _ViewMode { grid, list }

class FlashcardsTab extends StatefulWidget {
  final FlashcardService flashcardService;

  const FlashcardsTab({super.key, required this.flashcardService});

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

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Flashcard>>(
      stream: _cardsStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final allCards = snapshot.data ?? [];
        final cards = _filter(allCards);

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Kelime veya anlam ara...',
                  prefixIcon: const Icon(
                    Icons.search,
                    size: 20,
                    color: Color(0xFF9A9384),
                  ),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(
                            Icons.close,
                            size: 18,
                            color: Color(0xFF9A9384),
                          ),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                        ),
                  filled: true,
                  fillColor: const Color(0xFFF7F4E9),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFD8CFB8)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFD8CFB8)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFC9A227)),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
              child: Row(
                children: [
                  Text(
                    _query.isEmpty
                        ? '${allCards.length} kart'
                        : '${cards.length} sonuç',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF6B6558),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(
                      _mode == _ViewMode.grid
                          ? Icons.view_list_rounded
                          : Icons.grid_view_rounded,
                      color: const Color(0xFF2C3E50),
                    ),
                    tooltip: _mode == _ViewMode.grid
                        ? 'Liste görünümü'
                        : 'Kart görünümü',
                    onPressed: () {
                      setState(() {
                        _mode = _mode == _ViewMode.grid
                            ? _ViewMode.list
                            : _ViewMode.grid;
                      });
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: allCards.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.style_outlined,
                              size: 48,
                              color: Color(0xFFD8CFB8),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Kartoteğin henüz boş',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'İlk kelimeni ekleyerek başla.',
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    )
                  : cards.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.search_off_rounded,
                              size: 44,
                              color: Color(0xFFD8CFB8),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              '"$_query" için sonuç bulunamadı',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B6558),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : _mode == _ViewMode.grid
                  ? _buildGrid(cards)
                  : _buildList(cards),
            ),
          ],
        );
      },
    );
  }

  Widget _buildGrid(List<Flashcard> cards) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.72,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: cards.length,
      itemBuilder: (context, index) {
        final card = cards[index];
        return FlashcardWidget(
          card: card,
          onDelete: () => widget.flashcardService.deleteCard(card.id),
          onEdit: () => _openEdit(card),
        );
      },
    );
  }

  Widget _buildList(List<Flashcard> cards) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      itemCount: cards.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final card = cards[index];
        return _WordListTile(
          card: card,
          onDelete: () => widget.flashcardService.deleteCard(card.id),
          onEdit: () => _openEdit(card),
        );
      },
    );
  }
}

class _WordListTile extends StatelessWidget {
  final Flashcard card;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const _WordListTile({
    required this.card,
    required this.onDelete,
    required this.onEdit,
  });

  Future<void> _confirmAndDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFF7F4E9),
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
          color: const Color(0xFFF7F4E9),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFFD8CFB8)),
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14),
          title: Text(
            card.word,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
          ),
          subtitle: Text(
            card.meaning,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF6B6558)),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.edit_outlined,
                  size: 18,
                  color: Color(0xFF2C3E50),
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
                    color: Color(0xFF4A4842),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
