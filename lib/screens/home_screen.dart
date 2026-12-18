import '../widgets/reminders.dart';
import '../models/tongue.dart';
import '../data/languages.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/learner.dart';
import '../widgets/canary.dart';
import '../data/decks.dart';
import 'profile_screen.dart';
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
  final user = FirebaseAuth.instance.currentUser!;
  String get keyName => 'remlingo.language.v1.${user.uid}';
  Tongue? selected;
  int tab = 0;
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    String? code;
    try {
      code = await SharedPreferencesAsync().getString(keyName);
    } catch (_) {}
    if (mounted) setState(() => selected = Tongue.read(code));
  }

  Future<void> pick() async {
    final next = await showModalBottomSheet<Tongue>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Hangi dili çalışalım?',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  color: Color(0xff123d35),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Her dilin kartları, tekrarları ve XP’si ayrı tutulur.',
              ),
              const SizedBox(height: 16),
              for (final lang in Tongue.values)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Material(
                    color: lang == selected
                        ? const Color(0xffdef3e8)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      selected: lang == selected,
                      selectedColor: const Color(0xff09705a),
                      leading: Text(
                        lang.flag,
                        style: const TextStyle(fontSize: 28),
                      ),
                      title: Text(
                        lang.title,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(lang.native),
                      trailing: Icon(
                        lang == selected
                            ? Icons.check_circle
                            : Icons.chevron_right,
                      ),
                      onTap: () => Navigator.pop(ctx, lang),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
    if (!mounted || next == null || next == selected) return;
    setState(() => selected = next);
    try {
      await SharedPreferencesAsync().setString(keyName, next.name);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Dil değişti ama tercih cihaza kaydedilemedi.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) => selected == null
      ? const Scaffold(body: Center(child: CircularProgressIndicator()))
      : _Workspace(
          key: ValueKey(selected),
          language: selected!,
          pick: pick,
          tab: tab,
          onTab: (i) => tab = i,
        );
}

class _Workspace extends StatefulWidget {
  final Tongue language;
  final VoidCallback pick;
  final int tab;
  final ValueChanged<int> onTab;
  const _Workspace({
    super.key,
    required this.language,
    required this.pick,
    required this.tab,
    required this.onTab,
  });
  @override
  State<_Workspace> createState() => _WorkspaceState();
}

class _WorkspaceState extends State<_Workspace> {
  late int _index = widget.tab;
  final _authService = AuthService();
  late final _flashcardService = FlashcardService(widget.language);
  late final _noteService = GeneralNoteService(widget.language);

  final _user = FirebaseAuth.instance.currentUser!;
  late final journal = Journal(widget.language.scope(_user.uid));
  Learner profile = const Learner();
  bool ready = false;
  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final raw = await SharedPreferencesAsync().getString(
        learnerKey(_user.uid),
      );
      if (mounted) {
        setState(() {
          profile = languageProfile(raw, widget.language.name);
          ready = true;
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => ready = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Profil yüklenemedi. Varsayılan tercihler gösteriliyor.',
          ),
        ),
      );
    }
  }

  Future<void> _saveProfile(Learner value) async {
    final prefs = SharedPreferencesAsync();
    final key = learnerKey(_user.uid);
    final raw = await prefs.getString(key);
    await prefs.setString(
      key,
      saveLanguageProfile(raw, widget.language.name, value),
    );
    if (mounted) setState(() => profile = value);
  }

  void _openDeck() {
    final level = profile.level;
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => DeckPage(
          '$level • ${levelNames[level]}',
          packs(widget.language)[level]!,
          journal,
          _flashcardService,
          true,
        ),
      ),
    );
  }

  @override
  void dispose() {
    journal.dispose();
    super.dispose();
  }

  static const _titles = [
    'Remlingo',
    'Pratik',
    'Dil bilgisi',
    'Gelişim',
    'Profilim',
  ];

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
      await clearAlerts();
      await _authService.signOut();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: FittedBox(fit: BoxFit.scaleDown, child: Text(_titles[_index])),
        titleSpacing: 14,
        actionsPadding: const EdgeInsets.only(right: 4),
        backgroundColor: const Color(0xFFF5F8F6),
        foregroundColor: const Color(0xFF123D35),
        elevation: 0,
        actions: [
          TextButton(
            onPressed: widget.pick,
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xffdef3e8),
              foregroundColor: const Color(0xff104b3c),
              padding: const EdgeInsets.symmetric(horizontal: 10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${widget.language.flag} ${widget.language.title}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const Icon(Icons.expand_more, size: 18),
              ],
            ),
          ),
          if (_index != 4)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: IconButton(
                tooltip: 'Profilimi aç',
                onPressed: () {
                  widget.onTab(4);
                  setState(() => _index = 4);
                },
                icon: Canary(profile.avatar, size: 36),
              ),
            ),
        ],
      ),
      backgroundColor: const Color(0xFFF5F8F6),
      body: IndexedStack(
        index: _index,
        children: [
          FlashcardsTab(
            dailyGoal: profile.goal,
            openPack: ready ? _openDeck : null,
            packLevel: profile.level,
            flashcardService: _flashcardService,
            journal: journal,
          ),
          Practice(journal, _flashcardService),
          TopicsListView(noteService: _noteService),
          Stats(journal),
          ProfileScreen(
            profile: profile,
            email: _user.email ?? '',
            defaultName: (_user.displayName?.trim().isNotEmpty ?? false)
                ? _user.displayName!.trim()
                : (_user.email?.split('@').first ?? 'Remlingo'),
            journal: journal,
            ready: ready,
            signOut: _confirmSignOut,
            openStats: () {
              widget.onTab(3);
              setState(() => _index = 3);
            },
            openDeck: _openDeck,
            save: _saveProfile,
          ),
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
        onDestinationSelected: (i) {
          widget.onTab(i);
          setState(() => _index = i);
        },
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
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
