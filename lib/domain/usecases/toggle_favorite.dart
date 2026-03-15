import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/core/usecase/usecase.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/domain/repositories/note_repository.dart';

class ToggleFavoriteParams extends Equatable {
  final int id;

  const ToggleFavoriteParams(this.id);

  @override
  List<Object> get props => [id];
}

class ToggleFavorite extends UseCase<Note, ToggleFavoriteParams> {
  final NoteRepository repository;

  ToggleFavorite(this.repository);

  @override
  Future<Either<Failure, Note>> call(ToggleFavoriteParams params) async {
    return await repository.toggleFavorite(params.id);
  }
}
