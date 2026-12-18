import '../models/tongue.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/general_note.dart';

class GeneralNoteService {
  final Tongue language;
  GeneralNoteService([this.language = Tongue.en]);
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String? get _uid => FirebaseAuth.instance.currentUser?.uid;

  CollectionReference<Map<String, dynamic>> get _collection =>
      _db.collection('users').doc(_uid).collection('generalNotes');

  Stream<List<GeneralNote>> watchNotes() {
    return _collection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snap) => snap.docs
              .where((doc) => language.owns(doc.data()))
              .map((doc) => GeneralNote.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> addNote(String text) async {
    await _collection.add({
      'language': language.name,
      'text': text,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateNote(String id, String text) async {
    await _collection.doc(id).update({'text': text});
  }

  Future<void> deleteNote(String id) => _collection.doc(id).delete();
}
