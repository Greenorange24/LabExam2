import 'package:equatable/equatable.dart';
import 'package:labexam2/domain/entities/note.dart';

abstract class NoteState extends Equatable {
  @override
  List<Object> get props => [];
}

class NoteInitial extends NoteState {}

class NoteLoading extends NoteState {}

class NotesLoaded extends NoteState {
  final List<Note> notes;

  NotesLoaded(this.notes);

  @override
  List<Object> get props => [notes];
}

class NoteError extends NoteState {
  final String message;

  NoteError(this.message);

  @override
  List<Object> get props => [message];
}

class NoteAdded extends NoteState {
  final Note note;

  NoteAdded(this.note);

  @override
  List<Object> get props => [note];
}

class NoteUpdated extends NoteState {
  final Note note;

  NoteUpdated(this.note);

  @override
  List<Object> get props => [note];
}

class NoteDeleted extends NoteState {}

class NotesSearched extends NoteState {
  final List<Note> notes;

  NotesSearched(this.notes);

  @override
  List<Object> get props => [notes];
}

class NoteToggledFavorite extends NoteState {
  final Note note;

  NoteToggledFavorite(this.note);

  @override
  List<Object> get props => [note];
}
