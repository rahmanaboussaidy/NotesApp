import 'package:equatable/equatable.dart';
import 'package:objectbox/objectbox.dart';

@Entity()
class NoteModel extends Equatable {
  @Id()
  int noteId;
  final String title;
  final String subtitles;
    int id;

  String text;
  String? comment;

  /// Note: Stored in milliseconds without time zone info.
  DateTime date;

  NoteModel({
    required this.title,
    required this.subtitles,
    required this.id,
    required this.noteId,
  });

  NoteModel copyWith({
    String? newId,
    String? newTitle,
    String? newSubtitles,
    int? newnoteId,
  }) {
    return NoteModel(
      title: newTitle ?? title,
      subtitles: newSubtitles ?? subtitles,
      id: newId ?? id,
      noteId: newnoteId ?? noteId,
    );
  }

  @override
  List<Object?> get props => [title, subtitles, noteId];
}
