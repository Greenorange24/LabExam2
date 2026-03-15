import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/core/usecase/usecase.dart';
import 'package:labexam2/domain/repositories/ai_summary_repository.dart';

class SummarizeTextParams extends Equatable {
  final String text;

  const SummarizeTextParams(this.text);

  @override
  List<Object> get props => [text];
}

class SummarizeText extends UseCase<String, SummarizeTextParams> {
  final AiSummaryRepository repository;

  SummarizeText(this.repository);

  @override
  Future<Either<Failure, String>> call(SummarizeTextParams params) async {
    return await repository.summarizeText(params.text);
  }
}
