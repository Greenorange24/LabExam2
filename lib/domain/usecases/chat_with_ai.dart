import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:labexam2/core/error/failures.dart';
import 'package:labexam2/core/usecase/usecase.dart';
import 'package:labexam2/domain/repositories/ai_summary_repository.dart';

class ChatWithAIParams extends Equatable {
  final List<Map<String, String>> messages;

  const ChatWithAIParams(this.messages);

  @override
  List<Object> get props => [messages];
}

class ChatWithAI extends UseCase<String, ChatWithAIParams> {
  final AiSummaryRepository repository;

  ChatWithAI(this.repository);

  @override
  Future<Either<Failure, String>> call(ChatWithAIParams params) async {
    return await repository.chatWithAI(params.messages);
  }
}
