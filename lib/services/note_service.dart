import 'package:notesapp/Repository/note_repository.dart';
import 'package:notesapp/models/note_model.dart';

class NoteService extends NoteRepository{
  
  @override
  Future<bool> createNote(NoteModel note) {
    throw UnimplementedError();
  }

  @override
  Future deleteNote() {
    throw UnimplementedError();
  }

}