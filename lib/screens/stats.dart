import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../models/activity.dart';
import '../services/journal.dart';

class Stats extends StatefulWidget {
  final Journal journal;
  const Stats(this.journal, {super.key});
  @override
  State<Stats> createState() => _StatsState();
}

class _StatsState extends State<Stats> {
  late final Timer timer;
  bool xp = true;
  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(minutes: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.journal,
    builder: (_, child) {
      final a = widget.journal.data, now = DateTime.now();
      final attempts = a.total('tested'),
          correct = a.total('correct'),
          best = a.best;
      final dates = List.generate(7, (i) => shift(now, i - 6));
      final values = dates
          .map((d) => xp ? a.value(d, 'xp') : a.words(d).length)
          .toList();
      final peak = values.fold<int>(1, max);
      const labels = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];
      const heading = TextStyle(fontSize: 20, fontWeight: FontWeight.w800);
      final badges = [
        ('İlk adım', 'Bir kart çalış', a.xp > 0, Icons.eco_outlined),
        (
          'Ritim',
          '3 gün üst üste çalış',
          best >= 3,
          Icons.local_fire_department_outlined,
        ),
        ('Tam hafta', '7 günlük seri yap', best >= 7, Icons.date_range),
        ('Keskin göz', '25 doğru cevap ver', correct >= 25, Icons.gps_fixed),
        (
          'Altın kanat',
          '500 XP topla',
          a.xp >= 500,
          Icons.emoji_events_outlined,
        ),
      ];
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 36),
        children: [
          if (widget.journal.failed)
            const Text('Cihaz kaydına erişilemedi. İlerleme kaybolabilir.'),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xff103f36),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${a.xp} XP',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Color(0xffffd55e),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${a.streak(now)} günlük seri  •  Rekor $best gün',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Bugün ${a.value(now, "n")} yanıt verdin.',
                  style: const TextStyle(color: Color(0xffcff3dc)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Son 7 gün', style: heading),
          Wrap(
            spacing: 10,
            children: [
              ChoiceChip(
                label: const Text('XP'),
                selected: xp,
                onSelected: (_) => setState(() => xp = true),
              ),
              ChoiceChip(
                label: const Text('Farklı kelime'),
                selected: !xp,
                onSelected: (_) => setState(() => xp = false),
              ),
            ],
          ),
          Card(
            color: Colors.white,
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 18),
              child: Row(
                children: [
                  for (int j = 0; j < 7; j++)
                    Expanded(
                      child: Column(
                        children: [
                          FittedBox(
                            child: Text(
                              '${values[j]}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 105,
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                height: 3 + 102 * values[j] / peak,
                                width: 21,
                                decoration: BoxDecoration(
                                  color: values[j] == 0
                                      ? const Color(0xffdce7e3)
                                      : j == 6
                                      ? const Color(0xffffc940)
                                      : const Color(0xff09705a),
                                  borderRadius: BorderRadius.circular(9),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          FittedBox(child: Text(labels[dates[j].weekday - 1])),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Test ve yazma başarısı'),
            subtitle: Text('$attempts soruda $correct doğru'),
            trailing: Text(
              attempts == 0 ? '—' : '%${(100 * correct / attempts).round()}',
              style: heading,
            ),
          ),
          const Text('Rozetler', style: heading),
          for (final b in badges)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: b.$3
                    ? const Color(0xffffdf82)
                    : const Color(0xffe3ece8),
                child: Icon(b.$4),
              ),
              title: Text(b.$1),
              subtitle: Text(b.$2),
              trailing: Icon(b.$3 ? Icons.check_circle : Icons.lock_outline),
            ),
          const Text(
            'Her doğru yanıt veya “Bildim” 10 XP, diğer yanıtlar 2 XP kazandırır. Seri için her gün en az bir yanıt ver. İstatistikler bu cihazda, hesabına özel tutulur.',
          ),
        ],
      );
    },
  );
}
