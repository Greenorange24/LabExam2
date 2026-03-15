import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/core/usecase/usecase.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/domain/repositories/note_repository.dart';

class AddNoteParams extends Equatable {
  final Note note;

  const AddNoteParams(this.note);

  @override
  List<Object> get props => [note];
}

class AddNote extends UseCase<Note, AddNoteParams> {
  final NoteRepository repository;

  AddNote(this.repository);

  @override
  Future<Either<Failure, Note>> call(AddNoteParams params) async {
    return await repository.addNote(params.note);
  }
}
