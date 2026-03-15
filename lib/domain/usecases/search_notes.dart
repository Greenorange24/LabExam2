import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/core/usecase/usecase.dart';
import 'package:labexam2/domain/entities/note.dart';
import 'package:labexam2/domain/repositories/note_repository.dart';

class SearchNotesParams extends Equatable {
  final String query;

  const SearchNotesParams(this.query);

  @override
  List<Object> get props => [query];
}

class SearchNotes extends UseCase<List<Note>, SearchNotesParams> {
  final NoteRepository repository;

  SearchNotes(this.repository);

  @override
  Future<Either<Failure, List<Note>>> call(SearchNotesParams params) async {
    return await repository.searchNotes(params.query);
  }
}
