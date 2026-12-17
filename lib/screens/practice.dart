import '../widgets/add_card_sheet.dart';
import 'package:flutter/material.dart';
import '../data/decks.dart';
import '../models/activity.dart';
import '../models/flashcard.dart';
import '../services/flashcard_service.dart';
import '../services/journal.dart';
import '../widgets/speak.dart';

const ink = Color(0xff103f36);
const green = Color(0xff09705a);

class Practice extends StatelessWidget {
  final Journal journal;
  final FlashcardService service;
  const Practice(this.journal, this.service, {super.key});
  @override
  Widget build(BuildContext context) {
    Widget tile(String key, String title, List<Flashcard> cards, Color tint) {
      return Card(
        color: Colors.white,
        elevation: 0,
        margin: const EdgeInsets.only(bottom: 10),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 6,
          ),
          leading: Container(
            width: 50,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: tint,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              key,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: ink,
              ),
            ),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Text('${cards.length} kelime'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) =>
                  DeckPage(title, cards, journal, service, key != '★'),
            ),
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 32),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: ink,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bir deste seç',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 23,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Anlamını bul veya İngilizcesini yaz. Her turda en fazla 10 soru var.',
                      style: TextStyle(color: Color(0xffcef1df)),
                    ),
                  ],
                ),
              ),
              Image.asset('assets/icon/app_icon.png', width: 76),
            ],
          ),
        ),
        const SizedBox(height: 16),
        StreamBuilder<List<Flashcard>>(
          stream: service.watchCards(),
          builder: (_, snap) {
            if (snap.hasError) {
              return const Text(
                'Kendi kartların yüklenemedi. Hazır desteler kullanılabilir.',
              );
            }
            if (!snap.hasData) return const LinearProgressIndicator();
            if (snap.data!.isEmpty) return const SizedBox.shrink();
            return tile(
              '★',
              'Kendi kartlarım',
              snap.data!,
              const Color(0xffffe399),
            );
          },
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 12),
          child: Text(
            'Hazır desteler',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
          ),
        ),
        for (final e in decks.entries)
          tile(e.key, levelNames[e.key]!, e.value, switch (e.key[0]) {
            'A' => const Color(0xffcff3dc),
            'B' => const Color(0xffd8eaff),
            _ => const Color(0xffeae1ff),
          }),
        const Text(
          'Seviye grupları çalışma önerisidir.',
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class DeckPage extends StatelessWidget {
  final String title;
  final List<Flashcard> cards;
  final Journal journal;
  final FlashcardService service;
  final bool ready;
  const DeckPage(
    this.title,
    this.cards,
    this.journal,
    this.service,
    this.ready, {
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    void launch(bool writing) {
      final pool = cards
          .where((c) => c.word.trim().isNotEmpty && c.meaning.trim().isNotEmpty)
          .toList();
      final round =
          pool.where((c) => writing || choices(c, pool).length >= 2).toList()
            ..shuffle();
      if (round.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Test için farklı anlamlarda en az iki kelime gerekli. Yazma turunu deneyebilirsin.',
            ),
          ),
        );
        return;
      }
      Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => Quiz(round.take(10).toList(), pool, writing, journal),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(title, style: const TextStyle(fontSize: 20))),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: cards.length + 1,
          itemBuilder: (_, i) {
            if (i == 0) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FilledButton.icon(
                    onPressed: () => launch(false),
                    icon: const Icon(Icons.fact_check_outlined),
                    label: const Text('Çoktan seçmeli test'),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () => launch(true),
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('İngilizcesini yaz'),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    '${cards.length} kelime • Örnek için karta dokun',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                ],
              );
            }
            final c = cards[i - 1];
            return Card(
              elevation: 0,
              color: Colors.white,
              child: ExpansionTile(
                leading: Speak(c.word),
                title: Text(
                  c.word,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(c.meaning),
                children: [
                  if (c.example.isNotEmpty)
                    ListTile(
                      title: Text(c.example),
                      trailing: Speak(c.example),
                    ),
                  if (ready)
                    TextButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text('Kartlarıma ekle'),
                      onPressed: () async {
                        String msg;
                        try {
                          await service.importWord(c);
                          msg = 'Kart eklendi.';
                        } on DuplicateWord catch (e) {
                          if (context.mounted) {
                            await showModalBottomSheet<void>(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              builder: (_) => ExistingCard(e.card, service),
                            );
                          }
                          return;
                        } catch (_) {
                          msg = 'Eklenemedi. Bağlantını kontrol et.';
                        }
                        if (context.mounted) {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(msg)));
                        }
                      },
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class Quiz extends StatefulWidget {
  final List<Flashcard> round, pool;
  final bool writing;
  final Journal journal;
  const Quiz(this.round, this.pool, this.writing, this.journal, {super.key});
  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  final input = TextEditingController();
  late List<Flashcard> round = widget.round;
  int i = 0, points = 0;
  String? selected;
  bool right = false;
  final missed = <Flashcard>[];
  late List<String> options;
  Flashcard get card => round[i];
  void prepare() {
    selected = null;
    input.clear();
    options = i == round.length || widget.writing
        ? []
        : choices(card, widget.pool);
  }

  @override
  void initState() {
    super.initState();
    prepare();
  }

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  void submit(String answer) {
    if (selected != null || answer.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() {
      selected = answer.trim();
      right = widget.writing
          ? normalize(answer) == normalize(card.word)
          : answer == card.meaning;
      if (!right) missed.add(card);
      points += right ? 10 : 2;
      widget.journal.add(card.word, right);
    });
  }

  @override
  Widget build(BuildContext context) {
    final done = i == round.length;
    final answered = selected != null;
    return Scaffold(
      appBar: AppBar(title: Text(widget.writing ? 'Yazma' : 'Kelime testi')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            key: ValueKey(i),
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 510),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (done) ...[
                    Image.asset('assets/icon/app_icon.png', height: 90),
                    const SizedBox(height: 20),
                    Text(
                      '${round.length - missed.length} / ${round.length} doğru',
                      style: Theme.of(context).textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      '+$points XP',
                      style: const TextStyle(
                        color: green,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 18),
                    for (final c in missed)
                      ListTile(
                        title: Text(c.word),
                        subtitle: Text(c.meaning),
                        trailing: Speak(c.word),
                      ),
                    if (missed.isNotEmpty)
                      FilledButton(
                        onPressed: () => setState(() {
                          round = missed.toList()..shuffle();
                          missed.clear();
                          i = 0;
                          points = 0;
                          prepare();
                        }),
                        child: const Text('Yanlışları tekrar çöz'),
                      ),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Desteye dön'),
                    ),
                  ] else ...[
                    Text(
                      'SORU  ${i + 1} / ${round.length}     •     $points XP',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: green,
                      ),
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: (i + (answered ? 1 : 0)) / round.length,
                      minHeight: 7,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Text(
                            widget.writing
                                ? 'İngilizcesini yaz'
                                : 'Türkçe karşılığını seç',
                          ),
                          const SizedBox(height: 14),
                          Text(
                            widget.writing ? card.meaning : card.word,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 28,
                              color: ink,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          if (!widget.writing || answered) Speak(card.word),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    if (widget.writing) ...[
                      TextField(
                        controller: input,
                        readOnly: answered,
                        autocorrect: false,
                        enableSuggestions: false,
                        onSubmitted: submit,
                        decoration: const InputDecoration(
                          hintText: 'İngilizce kelime',
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (!answered)
                        FilledButton(
                          onPressed: () => submit(input.text),
                          child: const Text('Kontrol et'),
                        ),
                    ] else
                      for (final option in options)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Material(
                            color: !answered
                                ? Colors.white
                                : option == card.meaning
                                ? const Color(0xffc9f2d9)
                                : option == selected
                                ? const Color(0xffffded9)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            child: ListTile(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              onTap: answered ? null : () => submit(option),
                              title: Text(option),
                              trailing: answered && option == card.meaning
                                  ? const Icon(Icons.check, color: green)
                                  : answered && selected == option
                                  ? const Icon(Icons.close, color: Colors.red)
                                  : null,
                            ),
                          ),
                        ),
                    if (answered) ...[
                      Text(
                        right
                            ? 'Doğru!  +10 XP'
                            : 'Doğru cevap • ${widget.writing ? card.word : card.meaning}   +2 XP',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                          color: right ? green : const Color(0xffa53b21),
                        ),
                      ),
                      if (card.example.isNotEmpty)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(card.example),
                          trailing: Speak(card.example),
                        ),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () {
                          if (selected != null) {
                            setState(() {
                              i++;
                              prepare();
                            });
                          }
                        },
                        child: Text(
                          i + 1 == round.length ? 'Sonucu gör' : 'Sonraki soru',
                        ),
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
