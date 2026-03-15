import 'package:dartz/dartz.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/domain/entities/note.dart';

abstract class NoteRepository {
  Future<Either<Failure, List<Note>>> getNotes();
  Future<Either<Failure, Note>> getNote(int id);
  Future<Either<Failure, Note>> addNote(Note note);
  Future<Either<Failure, Note>> updateNote(Note note);
  Future<Either<Failure, void>> deleteNote(int id);
  Future<Either<Failure, List<Note>>> searchNotes(String query);
  Future<Either<Failure, Note>> toggleFavorite(int id);
}
