import 'package:flutter/material.dart';
import 'package:notesapp/AddNotes/addNotes.dart';
import 'package:notesapp/EditNotes/editnotes.dart';
import 'package:notesapp/models/note_model.dart';
import 'package:notesapp/services/objectbox.dart';
import 'package:notesapp/states/notes_notifier.dart';
import 'package:provider/provider.dart';

class NotesHome extends StatefulWidget {
  const NotesHome({super.key});

  @override
  State<NotesHome> createState() => _NotesHomeState();
}

class _NotesHomeState extends State<NotesHome> {
  final _noteInputController = TextEditingController();

  Future<void> _addNote() async {
    if (_noteInputController.text.isEmpty) return;

    final notesNotifier = context.read<NotesNotifier>();
    await notesNotifier.addNote(_noteInputController.text);
    _noteInputController.clear();
  }

  Future<void> _deleteNote(int id) async {
    final notesNotifier = context.read<NotesNotifier>();
    await notesNotifier.deleteNote(id);
  }

  GestureDetector Function(BuildContext, int) _itemBuilder(
    List<NoteModel> notes,
  ) =>
      (BuildContext context, int index) => GestureDetector(
        onLongPress: () => _deleteNote(notes[index].id),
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notes App')),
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
                          key: const Key('input'),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 10.0, right: 10.0),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'Long press a note to remove it',
                            style: TextStyle(
                              fontSize: 11.0,
                              color: Colors.grey,
                            ),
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
            child: Consumer<NotesNotifier>(
              builder: (context, notesNotifier, child) {
                if (notesNotifier.isLoading && notesNotifier.notes.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (notesNotifier.notes.isEmpty) {
                  return const Center(
                    child: Text(
                      'No notes yet. Add your first note!',
                      style: TextStyle(fontSize: 16.0, color: Colors.grey),
                    ),
                  );
                }

                return Stack(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      itemCount: notesNotifier.notes.length,
                      itemBuilder: _itemBuilder(notesNotifier.notes),
                    ),
                    if (notesNotifier.isLoading)
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 4.0,
                          child: const LinearProgressIndicator(),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Consumer<NotesNotifier>(
        builder: (context, notesNotifier, child) {
          return FloatingActionButton(
            key: const Key('submit'),
            onPressed: notesNotifier.isLoading ? null : _addNote,
            backgroundColor: notesNotifier.isLoading ? Colors.grey : null,
            child: notesNotifier.isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const Icon(Icons.add),
          );
        },
      ),
    );
  }
}
