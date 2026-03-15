import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/domain/repositories/note_repository.dart';
import 'package:labexam2/domain/usecases/update_note.dart';
import 'package:mocktail/mocktail.dart';

class MockNoteRepository extends Mock implements NoteRepository {}

void main() {
  late UpdateNote usecase;
  late MockNoteRepository mockRepository;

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
  });

  setUp(() {
    mockRepository = MockNoteRepository();
    usecase = UpdateNote(mockRepository);
  });

  final tNote = Note(
    id: 1,
    title: 'Updated Note',
    content: 'Updated content',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  test('should update note in repository', () async {
    // Arrange
    when(
      () => mockRepository.updateNote(any()),
    ).thenAnswer((_) async => Right(tNote));

    // Act
    final result = await usecase(UpdateNoteParams(tNote));

    // Assert
    expect(result, Right(tNote));
    verify(() => mockRepository.updateNote(tNote));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return failure when repository fails', () async {
    // Arrange
    final failure = CacheFailure('Database error');
    when(
      () => mockRepository.updateNote(any()),
    ).thenAnswer((_) async => Left(failure));

    // Act
    final result = await usecase(UpdateNoteParams(tNote));

    // Assert
    expect(result, Left(failure));
    verify(() => mockRepository.updateNote(tNote));
    verifyNoMoreInteractions(mockRepository);
  });
}
