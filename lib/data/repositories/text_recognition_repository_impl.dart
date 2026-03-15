import 'package:dartz/dartz.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/data/datasources/text_recognition_data_source.dart';
import 'package:labexam2/domain/repositories/text_recognition_repository.dart';

class TextRecognitionRepositoryImpl implements TextRecognitionRepository {
  final TextRecognitionDataSource dataSource;

  TextRecognitionRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, String>> recognizeTextFromImage(
    String imagePath,
  ) async {
    try {
      final text = await dataSource.recognizeText(imagePath);
      return Right(text);
    } catch (e) {
      return Left(MLKitFailure(e.toString()));
    }
  }
}
