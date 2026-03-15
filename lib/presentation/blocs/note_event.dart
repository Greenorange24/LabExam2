import 'package:equatable/equatable.dart';
import 'package:labexam2/domain/entities/note.dart';

abstract class NoteEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoadNotes extends NoteEvent {}

class AddNoteEvent extends NoteEvent {
  final Note note;

  AddNoteEvent(this.note);

  @override
  List<Object> get props => [note];
}

class UpdateNoteEvent extends NoteEvent {
  final Note note;

  UpdateNoteEvent(this.note);

  @override
  List<Object> get props => [note];
}

class DeleteNoteEvent extends NoteEvent {
  final int id;

  DeleteNoteEvent(this.id);

  @override
  List<Object> get props => [id];
}

class ToggleFavoriteEvent extends NoteEvent {
  final int id;

  ToggleFavoriteEvent(this.id);

  @override
  List<Object> get props => [id];
}

class SearchNotesEvent extends NoteEvent {
  final String query;

  SearchNotesEvent(this.query);

  @override
  List<Object> get props => [query];
}
