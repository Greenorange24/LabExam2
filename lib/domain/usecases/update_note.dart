import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/core/usecase/usecase.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/domain/repositories/note_repository.dart';

class UpdateNoteParams extends Equatable {
  final Note note;

  const UpdateNoteParams(this.note);

  @override
  List<Object> get props => [note];
}

class UpdateNote extends UseCase<Note, UpdateNoteParams> {
  final NoteRepository repository;

  UpdateNote(this.repository);

  @override
  Future<Either<Failure, Note>> call(UpdateNoteParams params) async {
    return await repository.updateNote(params.note);
  }
}
