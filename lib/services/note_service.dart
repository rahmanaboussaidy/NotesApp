import 'package:notesapp/Repository/note_repository.dart';
import 'package:notesapp/models/note_model.dart';
import 'package:notesapp/services/objectbox.dart';

class NoteService extends NoteRepository {
  NoteService(this.db) : super(db);

  late ObjectBox db;

  @override
  Future<bool> createNote(NoteModel note) async {
    await db.addNote('note');
    return true;
  }

  @override
  Future deleteNote() {
    throw UnimplementedError();
  }

  @override
  Stream<List<NoteModel>> getNotes() {
    return db.getNotes();
  }
}
