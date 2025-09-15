import 'package:flutter/material.dart';
import 'package:notesapp/Repository/note_repository.dart';
import 'package:notesapp/Welcome/Welcome.dart';
import 'package:notesapp/services/note_service.dart';
import 'package:notesapp/services/objectbox.dart';
import 'package:notesapp/states/notes_notifier.dart';
import 'package:provider/provider.dart';

/// Provides access to the ObjectBox Store throughout the app.
late ObjectBox objectbox;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  objectbox = await ObjectBox.create();

  runApp(
    ChangeNotifierProvider(
      create: (context) => NotesNotifier(NoteService(objectbox)),
      child: NotesApp(),
    ),
  );
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NotesApp',
      theme: ThemeData(colorSchemeSeed: Colors.blue),

      home: Welcome(),
    );
  }
}
