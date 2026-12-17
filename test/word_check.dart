import 'package:kelime_kartlari/models/card_lookup.dart';
import 'package:kelime_kartlari/models/flashcard.dart';
import 'package:kelime_kartlari/models/example_result.dart';

void main() {
  const old = Flashcard(
    id: 'old-id',
    word: 'Improve',
    meaning: 'geliştirmek',
    example: '',
    stage: 3,
  );
  const second = Flashcard(
    id: 'pack_A1_2',
    word: 'take off',
    meaning: 'kalkmak',
    example: '',
  );
  const list = [old, second];
  assert(matchWord(list, ' İMPROVE ')?.stage == 3);
  assert(matchWord(list, 'improve', exceptId: 'old-id') == null);
  assert(matchWord(list, ' TAKE  off ', exceptId: 'old-id') == second);
  assert(matchWord(list, 'improvement') == null);
  assert(wordId('DON’T') == wordId(" don't "));
  assert(wordId('İmprove') == wordId('improve'));
  assert(!wordId('a/b').contains('/'));
  assert(
    parseSentence('A remarkable\n day.', 'remarkable') == 'A remarkable day.',
  );
  var rejected = false;
  try {
    parseSentence('They are remarkably fast.', 'remarkable');
  } on FormatException {
    rejected = true;
  }
  assert(rejected);
  assert(aiIssue('403 App Check token invalid') == 'CHECK');
  assert(aiIssue('429 quota exceeded') == 'QUOTA');
  assert(aiIssue('Too many attempts') == 'WAIT');
  assert(aiIssue('Model not found') == 'MODEL');
  assert(aiIssue('SocketException') == 'NET');
}
