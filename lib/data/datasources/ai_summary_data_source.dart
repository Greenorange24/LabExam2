import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract class AiSummaryDataSource {
  Future<String> summarizeText(String text);
  Future<String> chatWithAI(List<Map<String, String>> messages);
}

class AiSummaryDataSourceImpl implements AiSummaryDataSource {
  final Dio dio;

  AiSummaryDataSourceImpl({required this.dio});

  @override
  Future<String> summarizeText(String text) async {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
    final url =
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent';

    final response = await dio.post(
      url,
      options: Options(headers: {'x-goog-api-key': apiKey}),
      data: {
        'contents': [
          {
            'parts': [
              {
                'text':
                    'Summarize the following text in a few sentences: $text',
              },
            ],
          },
        ],
      },
    );

    if (response.statusCode == 200) {
      final candidates = response.data['candidates'] as List;
      if (candidates.isNotEmpty) {
        final content = candidates[0]['content']['parts'][0]['text'];
        return content;
      }
    }
    throw Exception('Failed to summarize text');
  }

  @override
  Future<String> chatWithAI(List<Map<String, String>> messages) async {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
    final url =
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent';

    final contents = messages.map((msg) {
      return {
        'role': msg['role'],
        'parts': [
          {'text': msg['text']},
        ],
      };
    }).toList();

    final response = await dio.post(
      url,
      options: Options(headers: {'x-goog-api-key': apiKey}),
      data: {'contents': contents},
    );

    if (response.statusCode == 200) {
      final candidates = response.data['candidates'] as List;
      if (candidates.isNotEmpty) {
        final content = candidates[0]['content']['parts'][0]['text'];
        return content;
      }
    }
    throw Exception('Failed to chat with AI');
  }
}
