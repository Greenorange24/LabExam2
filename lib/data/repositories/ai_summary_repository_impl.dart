import 'package:dartz/dartz.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/data/datasources/ai_summary_data_source.dart';
import 'package:labexam2/domain/repositories/ai_summary_repository.dart';

class AiSummaryRepositoryImpl implements AiSummaryRepository {
  final AiSummaryDataSource dataSource;

  AiSummaryRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, String>> summarizeText(String text) async {
    try {
      final summary = await dataSource.summarizeText(text);
      return Right(summary);
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> chatWithAI(
    List<Map<String, String>> messages,
  ) async {
    try {
      final response = await dataSource.chatWithAI(messages);
      return Right(response);
    } catch (e) {
      return Left(NetworkFailure(e.toString()));
    }
  }
}
