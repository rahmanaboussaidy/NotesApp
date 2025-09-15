import 'package:notesapp/models/note_model.dart';
import 'package:notesapp/services/objectbox.dart';

abstract class NoteRepository {
  NoteRepository(ObjectBox objectbox);

  Future<bool> createNote(NoteModel note);

  Future deleteNote();

  Stream<List<NoteModel>> getNotes();

  // Future<void> initDatabase();
}
