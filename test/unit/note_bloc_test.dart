import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/core/usecase/usecase.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/domain/usecases/add_note.dart';
import 'package:labexam2/domain/usecases/delete_note.dart';
import 'package:labexam2/domain/usecases/get_notes.dart';
import 'package:labexam2/domain/usecases/search_notes.dart';
import 'package:labexam2/domain/usecases/toggle_favorite.dart';
import 'package:labexam2/domain/usecases/update_note.dart';
import 'package:labexam2/presentation/blocs/note_bloc.dart';
import 'package:labexam2/presentation/blocs/note_event.dart';
import 'package:labexam2/presentation/blocs/note_state.dart';
import 'package:mocktail/mocktail.dart';

class MockGetNotes extends Mock implements GetNotes {}

class MockAddNote extends Mock implements AddNote {}

class MockUpdateNote extends Mock implements UpdateNote {}

class MockDeleteNote extends Mock implements DeleteNote {}

class MockSearchNotes extends Mock implements SearchNotes {}

class MockToggleFavorite extends Mock implements ToggleFavorite {}

void main() {
  late NoteBloc bloc;
  late MockGetNotes mockGetNotes;
  late MockAddNote mockAddNote;
  late MockUpdateNote mockUpdateNote;
  late MockDeleteNote mockDeleteNote;
  late MockSearchNotes mockSearchNotes;
  late MockToggleFavorite mockToggleFavorite;

  setUpAll(() {
    registerFallbackValue(
      Note(
        id: 1,
        title: 'Fallback Note',
        content: 'Fallback content',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );
    registerFallbackValue(NoParams());
    registerFallbackValue(
      AddNoteParams(
        Note(
          id: 1,
          title: 'Fallback Note',
          content: 'Fallback content',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ),
    );
    registerFallbackValue(DeleteNoteParams(1));
    registerFallbackValue(
      UpdateNoteParams(
        Note(
          id: 1,
          title: 'Fallback Note',
          content: 'Fallback content',
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ),
    );
    registerFallbackValue(SearchNotesParams('query'));
    registerFallbackValue(ToggleFavoriteParams(1));
  });

  setUp(() {
    mockGetNotes = MockGetNotes();
    mockAddNote = MockAddNote();
    mockUpdateNote = MockUpdateNote();
    mockDeleteNote = MockDeleteNote();
    mockSearchNotes = MockSearchNotes();
    mockToggleFavorite = MockToggleFavorite();

    bloc = NoteBloc(
      getNotes: mockGetNotes,
      addNote: mockAddNote,
      updateNote: mockUpdateNote,
      deleteNote: mockDeleteNote,
      searchNotes: mockSearchNotes,
      toggleFavorite: mockToggleFavorite,
    );
  });

  const tId = 1;
  final tNote = Note(
    id: tId,
    title: 'Test Note',
    content: 'Test content',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );
  final tNotes = [tNote];

  group('LoadNotes', () {
    blocTest<NoteBloc, NoteState>(
      'should emit [NoteLoading, NotesLoaded] when data is gotten successfully',
      build: () {
        when(
          () => mockGetNotes.call(any()),
        ).thenAnswer((_) async => Right(tNotes));
        return bloc;
      },
      act: (bloc) => bloc.add(LoadNotes()),
      expect: () => [NoteLoading(), NotesLoaded(tNotes)],
      verify: (_) {
        verify(() => mockGetNotes.call(NoParams()));
      },
    );

    blocTest<NoteBloc, NoteState>(
      'should emit [NoteLoading, NoteError] when getting data fails',
      build: () {
        when(
          () => mockGetNotes.call(any()),
        ).thenAnswer((_) async => Left(CacheFailure('Database error')));
        return bloc;
      },
      act: (bloc) => bloc.add(LoadNotes()),
      expect: () => [NoteLoading(), NoteError('Database error')],
      verify: (_) {
        verify(() => mockGetNotes.call(NoParams()));
      },
    );
  });

  group('AddNote', () {
    blocTest<NoteBloc, NoteState>(
      'should emit [NoteLoading, NoteAdded] when note is added successfully',
      build: () {
        when(() => mockAddNote(any())).thenAnswer((_) async => Right(tNote));
        return bloc;
      },
      act: (bloc) => bloc.add(AddNoteEvent(tNote)),
      expect: () => [NoteLoading(), NoteAdded(tNote)],
      verify: (_) {
        verify(() => mockAddNote(AddNoteParams(tNote)));
      },
    );

    blocTest<NoteBloc, NoteState>(
      'should emit [NoteLoading, NoteError] when adding note fails',
      build: () {
        when(
          () => mockAddNote(any()),
        ).thenAnswer((_) async => Left(CacheFailure('Database error')));
        return bloc;
      },
      act: (bloc) => bloc.add(AddNoteEvent(tNote)),
      expect: () => [NoteLoading(), NoteError('Database error')],
      verify: (_) {
        verify(() => mockAddNote(AddNoteParams(tNote)));
      },
    );
  });

  group('ToggleFavorite', () {
    blocTest<NoteBloc, NoteState>(
      'should emit [NoteLoading, NoteToggledFavorite] when favorite is toggled successfully',
      build: () {
        when(
          () => mockToggleFavorite(any()),
        ).thenAnswer((_) async => Right(tNote));
        return bloc;
      },
      act: (bloc) => bloc.add(ToggleFavoriteEvent(tId)),
      expect: () => [NoteLoading(), NoteToggledFavorite(tNote)],
      verify: (_) {
        verify(() => mockToggleFavorite(ToggleFavoriteParams(tId)));
      },
    );

    blocTest<NoteBloc, NoteState>(
      'should emit [NoteLoading, NoteError] when toggling favorite fails',
      build: () {
        when(
          () => mockToggleFavorite(any()),
        ).thenAnswer((_) async => Left(CacheFailure('Database error')));
        return bloc;
      },
      act: (bloc) => bloc.add(ToggleFavoriteEvent(tId)),
      expect: () => [NoteLoading(), NoteError('Database error')],
      verify: (_) {
        verify(() => mockToggleFavorite(ToggleFavoriteParams(tId)));
      },
    );
  });
}
