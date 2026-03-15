import 'package:dartz/dartz.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/core/usecase/usecase.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/domain/repositories/note_repository.dart';

class GetNotes extends UseCase<List<Note>, NoParams> {
  final NoteRepository repository;

  GetNotes(this.repository);

  @override
  Future<Either<Failure, List<Note>>> call(NoParams params) async {
    return await repository.getNotes();
  }
}
