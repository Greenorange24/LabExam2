import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/domain/repositories/note_repository.dart';
import 'package:labexam2/domain/usecases/search_notes.dart';
import 'package:mocktail/mocktail.dart';

class MockNoteRepository extends Mock implements NoteRepository {}

void main() {
  late SearchNotes usecase;
  late MockNoteRepository mockRepository;

  setUp(() {
    mockRepository = MockNoteRepository();
    usecase = SearchNotes(mockRepository);
  });

  final tNotes = [
    Note(
      id: 1,
      title: 'Test Note',
      content: 'Test content',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];

  const tQuery = 'Test';

  test('should search notes from repository', () async {
    // Arrange
    when(
      () => mockRepository.searchNotes(any()),
    ).thenAnswer((_) async => Right(tNotes));

    // Act
    final result = await usecase(SearchNotesParams(tQuery));

    // Assert
    expect(result, Right(tNotes));
    verify(() => mockRepository.searchNotes(tQuery));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return failure when repository fails', () async {
    // Arrange
    final failure = CacheFailure('Database error');
    when(
      () => mockRepository.searchNotes(any()),
    ).thenAnswer((_) async => Left(failure));

    // Act
    final result = await usecase(SearchNotesParams(tQuery));

    // Assert
    expect(result, Left(failure));
    verify(() => mockRepository.searchNotes(tQuery));
    verifyNoMoreInteractions(mockRepository);
  });
}
