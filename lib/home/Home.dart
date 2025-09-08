import 'package:flutter/material.dart';
import 'package:notesapp/AddNotes/addNotes.dart';
import 'package:notesapp/EditNotes/editnotes.dart';
import 'package:notesapp/models/note_model.dart';
import 'package:notesapp/services/objectbox.dart';
import 'package:notesapp/states/notes_notifier.dart';
import 'package:provider/provider.dart';

class NotesHome extends StatefulWidget {
  final ObjectBox objectBox;
  const NotesHome({super.key, required this.objectBox});

  @override
  State<NotesHome> createState() => _NotesHomeState();
}

class _NotesHomeState extends State<NotesHome> {
  final _noteInputController = TextEditingController();

  Future<void> _addNote() async {
    if (_noteInputController.text.isEmpty) return;
    await widget.objectBox.addNote(_noteInputController.text);
    _noteInputController.text = '';
  }

  GestureDetector Function(BuildContext, int) _itemBuilder(
    List<NoteModel> notes,
  ) =>
      (BuildContext context, int index) => GestureDetector(
        onTap: () => widget.objectBox.removeNote(notes[index].id),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.black12)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 18.0,
                    horizontal: 10.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        notes[index].text,
                        style: const TextStyle(fontSize: 15.0),
                        // Provide a Key for the integration test
                        key: Key('list_item_$index'),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 5.0),
                        child: Text(
                          'Added on ${notes[index].dateFormat}',
                          style: const TextStyle(fontSize: 12.0),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );

  @override
  void dispose() {
    _noteInputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text('Notes App')),
    body: Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: 'Enter a new note',
                        ),
                        controller: _noteInputController,
                        onSubmitted: (value) => _addNote(),
                        // Provide a Key for the integration test
                        key: const Key('input'),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(top: 10.0, right: 10.0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'Tap a note to remove it',
                          style: TextStyle(fontSize: 11.0, color: Colors.grey),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: StreamBuilder<List<NoteModel>>(
            stream: widget.objectBox.getNotes(),
            builder: (context, snapshot) => ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              itemCount: snapshot.hasData ? snapshot.data!.length : 0,
              itemBuilder: _itemBuilder(snapshot.data ?? []),
            ),
          ),
        ),
      ],
    ),
    // We need a separate submit button because flutter_driver integration
    // test doesn't support submitting a TextField using "enter" key.
    // See https://github.com/flutter/flutter/issues/9383
    floatingActionButton: FloatingActionButton(
      key: const Key('submit'),
      onPressed: _addNote,
      child: const Icon(Icons.add),
    ),
  );
}
