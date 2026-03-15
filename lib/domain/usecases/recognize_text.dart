import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/core/usecase/usecase.dart';
import 'package:labexam2/domain/repositories/text_recognition_repository.dart';

class RecognizeTextParams extends Equatable {
  final String imagePath;

  const RecognizeTextParams(this.imagePath);

  @override
  List<Object> get props => [imagePath];
}

class RecognizeText extends UseCase<String, RecognizeTextParams> {
  final TextRecognitionRepository repository;

  RecognizeText(this.repository);

  @override
  Future<Either<Failure, String>> call(RecognizeTextParams params) async {
    return await repository.recognizeTextFromImage(params.imagePath);
  }
}
