import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/domain/repositories/note_repository.dart';
import 'package:labexam2/domain/usecases/toggle_favorite.dart';
import 'package:mocktail/mocktail.dart';

class MockNoteRepository extends Mock implements NoteRepository {}

void main() {
  late ToggleFavorite usecase;
  late MockNoteRepository mockRepository;

  setUp(() {
    mockRepository = MockNoteRepository();
    usecase = ToggleFavorite(mockRepository);
  });

  const tId = 1;
  final tNote = Note(
    id: tId,
    title: 'Test Note',
    content: 'Test content',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  test('should toggle favorite status in repository', () async {
    // Arrange
    when(
      () => mockRepository.toggleFavorite(any()),
    ).thenAnswer((_) async => Right(tNote));

    // Act
    final result = await usecase(ToggleFavoriteParams(tId));

    // Assert
    expect(result, Right(tNote));
    verify(() => mockRepository.toggleFavorite(tId));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return failure when repository fails', () async {
    // Arrange
    final failure = CacheFailure('Database error');
    when(
      () => mockRepository.toggleFavorite(any()),
    ).thenAnswer((_) async => Left(failure));

    // Act
    final result = await usecase(ToggleFavoriteParams(tId));

    // Assert
    expect(result, Left(failure));
    verify(() => mockRepository.toggleFavorite(tId));
    verifyNoMoreInteractions(mockRepository);
  });
}
