import 'package:kelime_kartlari/models/learner.dart';
import 'package:kelime_kartlari/data/decks.dart';

void main() {
  assert(learnerKey('one') != learnerKey('two'));
  assert(Learner.decode(null).goal == 10);
  assert(Learner.decode('{broken').level == 'B1');
  assert(Learner.decode('{"avatar":-2,"level":"A7","goal":0}').avatar == 0);
  assert(canaries.length == 9);
  int count = 0;
  for (int i = 0; i < canaries.length; i++) {
    for (final n in dailyGoals) {
      for (final l in levelNames.keys) {
        final a = Learner(name: ' Selda ', avatar: i, goal: n, level: l);
        final b = Learner.decode(a.encode());
        assert(
          b.name == 'Selda' && b.level == l && b.avatar == i && b.goal == n,
        );
        assert(decks[b.level]!.isNotEmpty);
        count++;
      }
    }
  }
  assert(count == 324);
}
