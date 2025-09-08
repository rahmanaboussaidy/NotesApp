
import 'package:notesapp/models/note_model.dart';

abstract class NoteRepository {
  Future <bool> createNote(NoteModel note);

  Future deleteNote();
}
