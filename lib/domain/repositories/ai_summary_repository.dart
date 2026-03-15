import 'package:dartz/dartz.dart';
import 'package:labexam2/core/error/failures.dart';

abstract class AiSummaryRepository {
  Future<Either<Failure, String>> summarizeText(String text);
  Future<Either<Failure, String>> chatWithAI(
    List<Map<String, String>> messages,
  );
}
