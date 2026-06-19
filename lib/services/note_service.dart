import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/note_model.dart';

class NoteService {
  final _db = FirebaseFirestore.instance;
  final _col = 'journals';

  // ── Read (realtime stream) ───────────────────────────────────────────────
  Stream<List<NoteModel>> getCatatan(String uid) {
    return _db
        .collection(_col)
        .where('userId', isEqualTo: uid)
        .snapshots()
        .map((snap) => snap.docs.map(NoteModel.fromDoc).toList());
  }

  // ── Create ───────────────────────────────────────────────────────────────
  Future<void> buatCatatan({
    required String uid,
    required String title,
    required String content,
  }) {
    return _db.collection(_col).add({
      'userId': uid,
      'title': title,
      'content': content,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': null,
    });
  }

  // ── Update ───────────────────────────────────────────────────────────────
  Future<void> editCatatan({
    required String docId,
    required String title,
    required String content,
  }) {
    return _db.collection(_col).doc(docId).update({
      'title': title,
      'content': content,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // ── Delete ───────────────────────────────────────────────────────────────
  Future<void> hapusCatatan(String docId) {
    return _db.collection(_col).doc(docId).delete();
  }
}
