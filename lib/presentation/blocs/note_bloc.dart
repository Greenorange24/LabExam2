import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:labexam2/core/usecase/usecase.dart';
import 'package:labexam2/domain/usecases/add_note.dart';
import 'package:labexam2/domain/usecases/delete_note.dart';
import 'package:labexam2/domain/usecases/get_notes.dart';
import 'package:labexam2/domain/usecases/search_notes.dart';
import 'package:labexam2/domain/usecases/toggle_favorite.dart';
import 'package:labexam2/domain/usecases/update_note.dart';
import 'package:labexam2/presentation/blocs/note_event.dart';
import 'package:labexam2/presentation/blocs/note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  final GetNotes getNotes;
  final AddNote addNote;
  final UpdateNote updateNote;
  final DeleteNote deleteNote;
  final SearchNotes searchNotes;
  final ToggleFavorite toggleFavorite;

  NoteBloc({
    required this.getNotes,
    required this.addNote,
    required this.updateNote,
    required this.deleteNote,
    required this.searchNotes,
    required this.toggleFavorite,
  }) : super(NoteInitial()) {
    on<LoadNotes>(_onLoadNotes);
    on<AddNoteEvent>(_onAddNote);
    on<UpdateNoteEvent>(_onUpdateNote);
    on<DeleteNoteEvent>(_onDeleteNote);
    on<SearchNotesEvent>(_onSearchNotes);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
  }

  Future<void> _onLoadNotes(LoadNotes event, Emitter<NoteState> emit) async {
    emit(NoteLoading());
    final result = await getNotes(NoParams());
    result.fold(
      (failure) => emit(NoteError(failure.message)),
      (notes) => emit(NotesLoaded(notes)),
    );
  }

  Future<void> _onAddNote(AddNoteEvent event, Emitter<NoteState> emit) async {
    emit(NoteLoading());
    final result = await addNote(AddNoteParams(event.note));
    result.fold((failure) => emit(NoteError(failure.message)), (note) {
      emit(NoteAdded(note));
      add(LoadNotes());
    });
  }

  Future<void> _onUpdateNote(
    UpdateNoteEvent event,
    Emitter<NoteState> emit,
  ) async {
    emit(NoteLoading());
    final result = await updateNote(UpdateNoteParams(event.note));
    result.fold((failure) => emit(NoteError(failure.message)), (note) {
      emit(NoteUpdated(note));
      add(LoadNotes());
    });
  }

  Future<void> _onDeleteNote(
    DeleteNoteEvent event,
    Emitter<NoteState> emit,
  ) async {
    emit(NoteLoading());
    final result = await deleteNote(DeleteNoteParams(event.id));
    result.fold((failure) => emit(NoteError(failure.message)), (_) {
      emit(NoteDeleted());
      add(LoadNotes());
    });
  }

  Future<void> _onSearchNotes(
    SearchNotesEvent event,
    Emitter<NoteState> emit,
  ) async {
    emit(NoteLoading());
    final result = await searchNotes(SearchNotesParams(event.query));
    result.fold(
      (failure) => emit(NoteError(failure.message)),
      (notes) => emit(NotesSearched(notes)),
    );
  }

  Future<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<NoteState> emit,
  ) async {
    emit(NoteLoading());
    final result = await toggleFavorite(ToggleFavoriteParams(event.id));
    result.fold((failure) => emit(NoteError(failure.message)), (note) {
      emit(NoteToggledFavorite(note));
      add(LoadNotes());
    });
  }
}
