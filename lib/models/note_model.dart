import 'package:equatable/equatable.dart';
import 'package:objectbox/objectbox.dart';
import 'package:intl/intl.dart';

@Entity()
class NoteModel extends Equatable {
  int id;
  int noteId;
  final String title;
  final String subtitles;
  String text;
  String? comment;
  int userId;


  /// Note: Stored in milliseconds without time zone info.
  DateTime date;

  NoteModel({
    this.userId = 0,
    required this.title,
    required this.subtitles,
    this.id = 0,
    this.noteId = 0,
    required this.text,
    this.comment,
    DateTime? date,
  }) : date = date ?? DateTime.now();

  String get dateFormat => DateFormat('dd.MM.yyyy hh:mm:ss').format(date);

  NoteModel copyWith({
    int? userId,
    int? newId,
    String? newTitle,
    String? newSubtitles,
    int? newnoteId,
    DateTime? newDate,
    String? newText,
    String? newComment,
  }) {
    return NoteModel(
      title: newTitle ?? title,
      subtitles: newSubtitles ?? subtitles,
      id: newId ?? id,
      noteId: newnoteId ?? noteId,
      text: newText ?? text,
      comment: newComment ?? comment,
      date: newDate ?? date,
    );
  }

  @override
  List<Object?> get props => [userId, title, subtitles, noteId, text, comment, date];
  
}
