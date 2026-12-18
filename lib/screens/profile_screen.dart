import 'package:flutter/material.dart';
import '../models/learner.dart';
import '../widgets/canary.dart';
import '../services/journal.dart';
import '../data/decks.dart';

const _pine = Color(0xff103f36),
    _gold = Color(0xffffd55e),
    _green = Color(0xff09705a);
const _title = TextStyle(
  fontSize: 19,
  fontWeight: FontWeight.w800,
  color: _pine,
  letterSpacing: -.4,
);

class ProfileScreen extends StatelessWidget {
  final Learner profile;
  final String email, defaultName;
  final Journal journal;
  final VoidCallback signOut, openStats, openDeck;
  final Future<void> Function(Learner) save;
  final bool ready;
  const ProfileScreen({
    super.key,
    required this.profile,
    required this.email,
    required this.defaultName,
    required this.journal,
    required this.signOut,
    required this.openStats,
    required this.openDeck,
    required this.save,
    required this.ready,
  });

  void edit(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (_) =>
        ProfileEditor(profile: profile, defaultName: defaultName, save: save),
  );

  @override
  Widget build(BuildContext context) {
    if (!ready) return const Center(child: CircularProgressIndicator());
    final name = profile.name.isEmpty ? defaultName : profile.name;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 570),
        child: ListenableBuilder(
          listenable: journal,
          builder: (context, _) {
            final a = journal.data;
            final now = DateTime.now();
            final earned = [
              a.xp > 0,
              a.best >= 3,
              a.best >= 7,
              a.total('correct') >= 25,
              a.xp >= 500,
            ].where((v) => v).length;
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 18),
                  decoration: BoxDecoration(
                    color: _pine,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    children: [
                      Semantics(
                        button: true,
                        label: 'Avatarı değiştir',
                        child: GestureDetector(
                          onTap: () => edit(context),
                          child: Stack(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: _gold,
                                  shape: BoxShape.circle,
                                ),
                                child: Canary(profile.avatar, size: 102),
                              ),
                              const Positioned(
                                bottom: 1,
                                right: 1,
                                child: CircleAvatar(
                                  radius: 17,
                                  backgroundColor: Colors.white,
                                  child: Icon(
                                    Icons.edit_rounded,
                                    size: 17,
                                    color: _pine,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: -.6,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      if (email.isNotEmpty)
                        Text(
                          email,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Color(0xffcee9dd)),
                        ),
                      const SizedBox(height: 15),
                      FilledButton.icon(
                        onPressed: () => edit(context),
                        style: FilledButton.styleFrom(
                          backgroundColor: _gold,
                          foregroundColor: _pine,
                          minimumSize: const Size(0, 44),
                        ),
                        icon: const Icon(Icons.tune_rounded, size: 19),
                        label: const Text('Profili düzenle'),
                      ),
                      const Divider(height: 32, color: Color(0xff39675c)),
                      Row(
                        children: [
                          _Metric(Icons.bolt_rounded, '${a.xp}', 'XP'),
                          _Metric(
                            Icons.local_fire_department_rounded,
                            '${a.streak(now)}',
                            'Günlük seri',
                          ),
                          _Metric(
                            Icons.emoji_events_rounded,
                            '$earned / 5',
                            'Rozet',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text('Çalışma planım', style: _title),
                const SizedBox(height: 10),
                Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(
                          Icons.track_changes_rounded,
                          color: _green,
                        ),
                        title: const Text('Günlük hedef'),
                        subtitle: Text('${profile.goal} farklı kelime'),
                        trailing: const Icon(Icons.edit_outlined, size: 19),
                        onTap: () => edit(context),
                      ),
                      const Divider(height: 1, indent: 54),
                      ListTile(
                        leading: const Icon(
                          Icons.menu_book_rounded,
                          color: _green,
                        ),
                        title: Text(
                          '${profile.level} • ${levelNames[profile.level]}',
                        ),
                        subtitle: const Text('Seçtiğim desteyi aç'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: openDeck,
                      ),
                      const Divider(height: 1, indent: 54),
                      ListTile(
                        leading: const Icon(
                          Icons.insights_rounded,
                          color: _green,
                        ),
                        title: const Text('Gelişim ve rozetler'),
                        subtitle: Text('En uzun seri • ${a.best} gün'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: openStats,
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(10, 14, 10, 4),
                  child: Text(
                    'Adın ve avatarın tüm dillerde aynı kalır. Seviyen ve günlük hedefin her dil için bu cihazda ayrı saklanır.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Color(0xff546963)),
                  ),
                ),
                TextButton.icon(
                  onPressed: signOut,
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xffa33030),
                  ),
                  icon: const Icon(Icons.logout_rounded),
                  label: const Text('Çıkış yap'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final IconData icon;
  final String number, label;
  const _Metric(this.icon, this.number, this.label);
  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        Icon(icon, color: _gold, size: 22),
        FittedBox(
          child: Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Color(0xffcee9dd), fontSize: 12),
        ),
      ],
    ),
  );
}

class ProfileEditor extends StatefulWidget {
  final Learner profile;
  final String defaultName;
  final Future<void> Function(Learner) save;
  const ProfileEditor({
    super.key,
    required this.profile,
    required this.defaultName,
    required this.save,
  });
  @override
  State<ProfileEditor> createState() => _ProfileEditorState();
}

class _ProfileEditorState extends State<ProfileEditor> {
  late final name = TextEditingController(text: widget.profile.name);
  late int avatar = widget.profile.avatar;
  late int goal = widget.profile.goal;
  late String level = widget.profile.level;
  bool busy = false;
  String? error;
  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (busy) return;
    FocusScope.of(context).unfocus();
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await widget.save(
        Learner(
          avatar: avatar,
          name: name.text.trim(),
          goal: goal,
          level: level,
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (mounted) {
        setState(() {
          busy = false;
          error = 'Profil kaydedilemedi. Tekrar dene.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        18 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: AbsorbPointer(
        absorbing: busy,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Expanded(child: Text('Profili düzenle', style: _title)),
                IconButton(
                  tooltip: 'Vazgeç',
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 305),
                child: LayoutBuilder(
                  builder: (context, limits) {
                    final diameter = (limits.maxWidth - 24) / 3;
                    return Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: [
                        for (int i = 0; i < canaries.length; i++)
                          Semantics(
                            button: true,
                            selected: i == avatar,
                            child: GestureDetector(
                              onTap: () {
                                FocusScope.of(context).unfocus();
                                setState(() => avatar = i);
                              },
                              child: Stack(
                                children: [
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 160),
                                    padding: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        width: 3,
                                        color: i == avatar
                                            ? _green
                                            : Colors.transparent,
                                      ),
                                    ),
                                    child: Canary(i, size: diameter - 12),
                                  ),
                                  if (i == avatar)
                                    const Positioned(
                                      right: 2,
                                      bottom: 2,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundColor: _green,
                                        child: Icon(
                                          Icons.check_rounded,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              canaries[avatar],
              style: const TextStyle(
                color: _green,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: name,
              maxLength: 28,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Görünen ad',
                hintText: widget.defaultName,
                floatingLabelBehavior: FloatingLabelBehavior.always,
                prefixIcon: const Icon(Icons.person_outline_rounded),
              ),
            ),
            const Text('Günlük kelime hedefi', style: _title),
            Wrap(
              spacing: 7,
              children: [
                for (final n in dailyGoals)
                  ChoiceChip(
                    showCheckmark: false,
                    selected: goal == n,
                    label: Text('$n'),
                    onSelected: (_) => setState(() => goal = n),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('Çalışma seviyem', style: _title),
            Wrap(
              spacing: 7,
              children: [
                for (final l in levelNames.keys)
                  ChoiceChip(
                    showCheckmark: false,
                    selected: level == l,
                    label: Text(l),
                    onSelected: (_) => setState(() => level = l),
                  ),
              ],
            ),
            Text('Profilde açılacak deste • ${levelNames[level]}'),
            const SizedBox(height: 18),
            if (error != null)
              Text(error!, style: const TextStyle(color: Colors.red)),
            FilledButton(
              onPressed: busy ? null : submit,
              child: Text(busy ? 'Kaydediliyor…' : 'Kaydet'),
            ),
          ],
        ),
      ),
    ),
  );
}
