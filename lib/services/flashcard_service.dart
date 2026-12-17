import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/flashcard.dart';

class FlashcardService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String? get _uid => FirebaseAuth.instance.currentUser?.uid;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _db.collection('users').doc(_uid).collection('flashcards');

  Stream<List<Flashcard>> watchCards() {
    return _collection.snapshots().map((snap) {
      final list = snap.docs
          .map((doc) => Flashcard.fromMap(doc.id, doc.data()))
          .toList();
      list.sort((a, b) => a.word.toLowerCase().compareTo(b.word.toLowerCase()));
      return list;
    });
  }

  Future<void> addCard({
    required String word,
    required String meaning,
    required String example,
  }) async {
    await _collection.add({
      'word': word,
      'meaning': meaning,
      'example': example,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteCard(String id) => _collection.doc(id).delete();

  Future<void> updateCard({
    required String id,
    required String word,
    required String meaning,
    required String example,
  }) async {
    await _collection.doc(id).update({
      'word': word,
      'meaning': meaning,
      'example': example,
    });
  }
}
