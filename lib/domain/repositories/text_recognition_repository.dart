import 'package:dartz/dartz.dart';
import 'package:labexam2/core/error/failures.dart';

abstract class TextRecognitionRepository {
  Future<Either<Failure, String>> recognizeTextFromImage(String imagePath);
}
