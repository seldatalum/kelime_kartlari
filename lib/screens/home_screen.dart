import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/flashcard_service.dart';
import '../services/general_note_service.dart';
import '../widgets/add_card_sheet.dart';
import '../widgets/add_note_sheet.dart';
import 'flashcards_tab.dart';
import 'topics_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  final _authService = AuthService();
  final _flashcardService = FlashcardService();
  final _noteService = GeneralNoteService();

  static const _titles = ['Kelime Kartlarım', 'Konu Hatırlama'];

  Future<void> _confirmSignOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFF7F4E9),
        title: const Text('Çıkış yap'),
        content: const Text('Hesabından çıkış yapmak istediğine emin misin?'),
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
            child: const Text('Çıkış Yap'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _authService.signOut();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_index]),
        backgroundColor: const Color(0xFFEFEBDD),
        foregroundColor: const Color(0xFF2B2A28),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Çıkış yap',
            onPressed: _confirmSignOut,
          ),
        ],
      ),
      backgroundColor: const Color(0xFFEFEBDD),
      body: IndexedStack(
        index: _index,
        children: [
          FlashcardsTab(flashcardService: _flashcardService),
          TopicsListView(noteService: _noteService),
        ],
      ),
      floatingActionButton: _index == 0
          ? FloatingActionButton.extended(
              backgroundColor: const Color(0xFFB33A3A),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) =>
                      AddCardSheet(flashcardService: _flashcardService),
                );
              },
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text(
                'Kart Ekle',
                style: TextStyle(color: Colors.white),
              ),
            )
          : FloatingActionButton.extended(
              backgroundColor: const Color(0xFF2C3E50),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) => AddNoteSheet(noteService: _noteService),
                );
              },
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text(
                'Not Ekle',
                style: TextStyle(color: Colors.white),
              ),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        backgroundColor: const Color(0xFFF7F4E9),
        indicatorColor: const Color(0xFFC9A227).withOpacity(0.25),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.style_outlined),
            selectedIcon: Icon(Icons.style),
            label: 'Kartlarım',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Konular',
          ),
        ],
      ),
    );
  }
}
