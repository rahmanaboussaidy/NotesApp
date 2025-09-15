// a class should extend a change notifier
// Declare  the variable as private for the things u want to track their states
// create a getter for those variables
// A pure function which changes the data

import 'package:flutter/material.dart';
import 'package:notesapp/Repository/note_repository.dart';
import 'package:notesapp/models/note_model.dart';
import 'package:notesapp/services/note_service.dart';
import 'package:notesapp/services/objectbox.dart';

class NotesNotifier extends ChangeNotifier {
  final NoteService _noteService;
  List<NoteModel> _notes = [];
  bool _isLoading = false;

  List<NoteModel> get notes => _notes;
  bool get isLoading => _isLoading;

  NotesNotifier(this._noteService) {
    _loadNotes();
  }

  void _loadNotes() {
    _noteService.getNotes().listen((notes) {
      _notes = notes;
      notifyListeners();
    });
  }

  Future<void> addNote(String text) async {
    _isLoading = true;
    notifyListeners();

    final note = NoteModel(
      text: text,
      date: DateTime.now(),
      title: '',
      subtitles: '',
    );
    Future.delayed(Duration(seconds: 5), () async {
      await _noteService.createNote(note);
    });

    _isLoading = false;
    notifyListeners();
  }

  Future<void> deleteNote(int id) async {
    _isLoading = true;
    notifyListeners();

    await _noteService.deleteNote();

    _isLoading = false;
    notifyListeners();
  }
}
