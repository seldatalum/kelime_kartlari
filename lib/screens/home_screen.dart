import 'package:firebase_auth/firebase_auth.dart';
import '../services/journal.dart';
import 'practice.dart';
import 'stats.dart';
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

  late final journal = Journal(FirebaseAuth.instance.currentUser!.uid);
  @override
  void dispose() {
    journal.dispose();
    super.dispose();
  }

  static const _titles = ['Remlingo', 'Pratik', 'Dil bilgisi', 'Gelişim'];

  Future<void> _confirmSignOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFFFFFFFF),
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
        backgroundColor: const Color(0xFFF5F8F6),
        foregroundColor: const Color(0xFF123D35),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Çıkış yap',
            onPressed: _confirmSignOut,
          ),
        ],
      ),
      backgroundColor: const Color(0xFFF5F8F6),
      body: IndexedStack(
        index: _index,
        children: [
          FlashcardsTab(flashcardService: _flashcardService, journal: journal),
          Practice(journal, _flashcardService),
          TopicsListView(noteService: _noteService),
          Stats(journal),
        ],
      ),
      floatingActionButton: _index == 0
          ? FloatingActionButton.extended(
              backgroundColor: const Color(0xFF09705A),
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
          : _index != 2
          ? null
          : FloatingActionButton.extended(
              backgroundColor: const Color(0xFF09705A),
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
        backgroundColor: const Color(0xFFFFFFFF),
        indicatorColor: const Color(0xFFCAEFDA),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.style_outlined),
            selectedIcon: Icon(Icons.style),
            label: 'Kartlar',
          ),
          NavigationDestination(
            icon: Icon(Icons.bolt_outlined),
            selectedIcon: Icon(Icons.bolt),
            label: 'Pratik',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Konular',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_rounded),
            label: 'Gelişim',
          ),
        ],
      ),
    );
  }
}
