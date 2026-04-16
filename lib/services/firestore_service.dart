import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/note_model.dart';

class FirestoreService {
  final CollectionReference _notes =
      FirebaseFirestore.instance.collection('notes');

  Future<void> addNote(NoteModel note) async {
    await _notes.add(note.toMap());
  }

  Stream<List<NoteModel>> getNotes() {
    return _notes
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => NoteModel.fromFirestore(doc))
          .toList();
    });
  }

  Future<void> updateNote(NoteModel note) async {
    await _notes.doc(note.id).update(note.toMap());
  }

  Future<void> deleteNote(String id) async {
    await _notes.doc(id).delete();
  }
}