import '../models/tongue.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/card_lookup.dart';
import '../models/flashcard.dart';
import '../models/review.dart';

class DuplicateWord implements Exception {
  final Flashcard card;
  const DuplicateWord(this.card);
}

class FlashcardService {
  final Tongue language;
  FlashcardService([this.language = Tongue.en]);
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String _uid = FirebaseAuth.instance.currentUser!.uid;
  bool _synced = false;
  List<Flashcard> _latest = const [];
  CollectionReference<Map<String, dynamic>> get _collection =>
      _db.collection('users').doc(_uid).collection('flashcards');

  // Older English documents have no language field.
  Query<Map<String, dynamic>> get _query => language == Tongue.en
      ? _collection
      : _collection.where('language', isEqualTo: language.name);
  Flashcard? existing(String word, {String? exceptId}) =>
      matchWord(_latest, word, exceptId: exceptId);

  Stream<List<Flashcard>> watchCards() {
    return _query.snapshots(includeMetadataChanges: true).map((snap) {
      final list = snap.docs
          .where((doc) => language.owns(doc.data()))
          .map((doc) => Flashcard.fromMap(doc.id, doc.data()))
          .toList();
      list.sort((a, b) => a.word.toLowerCase().compareTo(b.word.toLowerCase()));
      _synced = !snap.metadata.isFromCache;
      _latest = list;
      return list;
    });
  }

  Future<void> addCard({
    required String word,
    required String meaning,
    required String example,
  }) => _save(word, meaning, example);

  Future<void> importWord(Flashcard card) =>
      _save(card.word, card.meaning, card.example);

  Future<void> _save(
    String word,
    String meaning,
    String example, {
    String? id,
  }) async {
    final collection = _collection;
    final target = collection.doc(language.document(wordId(word)));
    // Earlier releases used random IDs or pack IDs. Check those too.
    final cards = _synced
        ? _latest
        : (await _query.get(const GetOptions(source: Source.server))).docs
              .where((d) => language.owns(d.data()))
              .map((d) => Flashcard.fromMap(d.id, d.data()));
    final other = matchWord(cards, word, exceptId: id);
    if (other != null) throw DuplicateWord(other);
    final fields = {
      'language': language.name,
      'word': word.trim(),
      'meaning': meaning.trim(),
      'example': example.trim(),
    };
    final collision = await _db.runTransaction<Flashcard?>((tx) async {
      final prior = id == null ? null : collection.doc(id);
      final current = prior == null ? null : (await tx.get(prior)).data();
      if (prior != null && (current == null || !language.owns(current))) {
        throw StateError('Kart artık mevcut değil.');
      }
      if (prior != null &&
          current != null &&
          wordKey(current['word'] as String) == wordKey(word)) {
        tx.update(prior, fields);
        return null;
      }
      final taken = (await tx.get(target)).data();
      if (taken != null) {
        return Flashcard.fromMap(target.id, taken);
      }
      tx.set(target, <String, dynamic>{
        if (current != null)
          ...current
        else
          'createdAt': FieldValue.serverTimestamp(),
        ...fields,
      });
      if (prior != null) tx.delete(prior);
      return null;
    });
    if (collision != null) throw DuplicateWord(collision);
  }

  Future<void> review(Flashcard card, bool known) =>
      _collection.doc(card.id).update(schedule(card, known, DateTime.now()));
  Future<void> deleteCard(String id) => _collection.doc(id).delete();
  Future<void> updateCard({
    required String id,
    required String word,
    required String meaning,
    required String example,
  }) => _save(word, meaning, example, id: id);
}
