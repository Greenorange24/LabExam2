import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/core/usecase/usecase.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/domain/repositories/note_repository.dart';
import 'package:labexam2/domain/usecases/get_notes.dart';
import 'package:mocktail/mocktail.dart';

class MockNoteRepository extends Mock implements NoteRepository {}

void main() {
  late GetNotes usecase;
  late MockNoteRepository mockRepository;

  setUp(() {
    mockRepository = MockNoteRepository();
    usecase = GetNotes(mockRepository);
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

  test('should get notes from repository', () async {
    // Arrange
    when(
      () => mockRepository.getNotes(),
    ).thenAnswer((_) async => Right(tNotes));

    // Act
    final result = await usecase(NoParams());

    // Assert
    expect(result, Right(tNotes));
    verify(() => mockRepository.getNotes());
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return failure when repository fails', () async {
    // Arrange
    final failure = CacheFailure('Database error');
    when(
      () => mockRepository.getNotes(),
    ).thenAnswer((_) async => Left(failure));

    // Act
    final result = await usecase(NoParams());

    // Assert
    expect(result, Left(failure));
    verify(() => mockRepository.getNotes());
    verifyNoMoreInteractions(mockRepository);
  });
}
