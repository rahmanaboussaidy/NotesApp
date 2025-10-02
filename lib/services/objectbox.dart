import 'package:notesapp/models/note_model.dart';
import 'package:objectbox/objectbox.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'objectbox.g.dart';
// created by `dart run build_runner build`

/// Provides access to the ObjectBox Store throughout the app.
///
/// Create this in the apps main function.
class ObjectBox {
  /// The Store of this app.
  late final Store _store;

  /// A Box of notes.
  late final Box<NoteModel> _noteBox;

  ObjectBox._create(this._store) {
    _noteBox = Box<NoteModel>(_store);

    // Add some demo data if the box is empty.
    // if (_noteBox.isEmpty()) {
    //   _putDemoData();
    // }
  }

  /// Create an instance of ObjectBox to use throughout the app.
  static Future<ObjectBox> create() async {
    //store >box
    //
    final store = await openStore(
      directory: p.join(
        (await getApplicationDocumentsDirectory()).path,
        "notesapp-demo",
      ),
      macosApplicationGroup: "objectbox.demo",
    );
    return ObjectBox._create(store);
  }

  Stream<List<NoteModel>> getNotes() {
    // Query for all notes, sorted by their date.
    // https://docs.objectbox.io/queries
    final builder = _noteBox.query().order(
      NoteModel_.date,
      flags: Order.descending,
    );
    // Build and watch the query,
    // set triggerImmediately to emit the query immediately on listen.
    return builder
        .watch(triggerImmediately: true)
        // Map it to a list of notes to be used by a StreamBuilder.
        .map((query) => query.find());
  }

  /// Add a note.
  ///
  /// To avoid frame drops, run ObjectBox operations that take longer than a
  /// few milliseconds, e.g. putting many objects, asynchronously.
  /// For this example only a single object is put which would also be fine if
  /// done using [Box.put].
  Future<void> addNote(String text) =>
      _noteBox.putAsync(NoteModel(text: text, title: '', subtitles: '',userId: 0));

  Future<void> removeNote(int id) => _noteBox.removeAsync(id);
}
