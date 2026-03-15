import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/domain/repositories/note_repository.dart';
import 'package:labexam2/domain/usecases/delete_note.dart';
import 'package:mocktail/mocktail.dart';

class MockNoteRepository extends Mock implements NoteRepository {}

void main() {
  late DeleteNote usecase;
  late MockNoteRepository mockRepository;

  setUp(() {
    mockRepository = MockNoteRepository();
    usecase = DeleteNote(mockRepository);
  });

  const tId = 1;

  test('should delete note from repository', () async {
    // Arrange
    when(
      () => mockRepository.deleteNote(any()),
    ).thenAnswer((_) async => const Right(null));

    // Act
    final result = await usecase(DeleteNoteParams(tId));

    // Assert
    expect(result, const Right(null));
    verify(() => mockRepository.deleteNote(tId));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return failure when repository fails', () async {
    // Arrange
    final failure = CacheFailure('Database error');
    when(
      () => mockRepository.deleteNote(any()),
    ).thenAnswer((_) async => Left(failure));

    // Act
    final result = await usecase(DeleteNoteParams(tId));

    // Assert
    expect(result, Left(failure));
    verify(() => mockRepository.deleteNote(tId));
    verifyNoMoreInteractions(mockRepository);
  });
}
