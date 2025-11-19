import 'package:uts/models/note.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class NotesService {
  final CollectionReference _col = FirebaseFirestore.instance.collection('notes');

  // create
  Future<void> addNote({
    required String userId,
    required String title,
    required String content,
  }) async {
    final now = DateTime.now().toUtc();
    await _col.add({
      'title': title,
      'content': content,
      'createdAt': now,
      'updatedAt': now,
      'userId': userId,
    });
  }

  Stream<List<Note>> notesStream(String userId) {
    return _col
        .where('userId', isEqualTo: userId)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => Note.fromFirestore(d.id, d.data() as Map<String, dynamic>))
            .toList());
  }

  Future<void> updateNote({
    required String id,
    required String title,
    required String content,
  }) async {
    await _col.doc(id).update({
      'title': title,
      'content': content,
      'updatedAt': DateTime.now().toUtc(),
    });
  }

  Future<void> deleteNote(String id) async {
    await _col.doc(id).delete();
  }
}
