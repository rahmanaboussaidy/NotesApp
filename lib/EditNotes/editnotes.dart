import 'package:flutter/material.dart';
import 'package:notesapp/home/Home.dart';
import 'package:notesapp/models/note_model.dart';
import 'package:notesapp/services/objectbox.dart';
import 'package:notesapp/states/notes_notifier.dart';
import 'package:provider/provider.dart';

class Editnotes extends StatefulWidget {
  const Editnotes({super.key, required this.note, required this.objectBox});
  final NoteModel note;
  final ObjectBox objectBox;

  @override
  State<Editnotes> createState() => _EditnotesState();
}

class _EditnotesState extends State<Editnotes> {
  late TextEditingController editTitleController;
  late TextEditingController editSubtitleController;
  late TextEditingController editTextController;

  @override
  void initState() {
    editTitleController = TextEditingController(text: widget.note.title);
    editSubtitleController = TextEditingController(text: widget.note.subtitles);
    editTextController = TextEditingController(text: widget.note.text);
    super.initState();
  }

  Future<void> _addNote() async {
    if (editTitleController.text.isEmpty || editSubtitleController.text.isEmpty)
      return;
    await widget.objectBox.addNote(editSubtitleController.value.text);
    editTitleController.text = '';
    editSubtitleController.text = '';
    editTextController.text = '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notes")),

      body: Column(
        children: [
          TextField(
            controller: editTitleController,

            // decoration: InputDecoration(labelText: 'Enter your text'),
          ),
          TextField(
            controller: editSubtitleController,
            decoration: InputDecoration(labelText: 'Enter your text'),
          ),
        ],
      ),

      floatingActionButton: OutlinedButton(
        onPressed: () {
          var myedit = widget.note.copyWith(
            newTitle: editTitleController.value.text,
            newSubtitles: editSubtitleController.value.text,
          );

          // Navigator.push(
          //   context,
          //   MaterialPageRoute(
          //     builder: (context) => NotesHome(objectBox: widget.objectBox),
          //   ),
          // );
          _addNote();

          // context.read<NotesNotifier>().updateNote(myedit);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Edited Notes Saved succesfully")),
          );
        },
        child: Text('save'),
      ),
    );
  }
}
