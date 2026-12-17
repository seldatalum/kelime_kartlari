import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TopicNoteService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String? get _uid => FirebaseAuth.instance.currentUser?.uid;

  DocumentReference<Map<String, dynamic>> _doc(String topicId) =>
      _db.collection('users').doc(_uid).collection('topicNotes').doc(topicId);

  Stream<String> watchNote(String topicId) {
    return _doc(
      topicId,
    ).snapshots().map((snap) => (snap.data()?['note'] as String?) ?? '');
  }

  Future<void> saveNote(String topicId, String note) async {
    await _doc(
      topicId,
    ).set({'note': note, 'updatedAt': FieldValue.serverTimestamp()});
  }
}
