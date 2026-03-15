import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

// Conditional imports for web
import 'dart:js' as js if (dart.library.html) 'dart:js';

abstract class TextRecognitionDataSource {
  Future<String> recognizeText(String imagePath);
}

class TextRecognitionDataSourceImpl implements TextRecognitionDataSource {
  final TextRecognizer _textRecognizer = TextRecognizer();

  @override
  Future<String> recognizeText(String imagePath) async {
    if (kIsWeb) {
      return _recognizeTextWeb(imagePath);
    }
    final inputImage = InputImage.fromFilePath(imagePath);
    final recognizedText = await _textRecognizer.processImage(inputImage);
    await _textRecognizer.close();
    return recognizedText.text;
  }

  Future<String> _recognizeTextWeb(String imagePath) async {
    try {
      // For web, we need to use Tesseract.js
      // The imagePath is actually a data URL or blob URL from image_picker
      final result = await _callTesseractJS(imagePath);
      return result;
    } catch (e) {
      throw Exception('Failed to recognize text on web: $e');
    }
  }

  Future<String> _callTesseractJS(String imageUrl) async {
    if (!kIsWeb) return '';

    // Create a promise that resolves with the OCR result
    final completer = Completer<String>();

    // JavaScript code to run Tesseract
    final jsCode = '''
      (async function() {
        try {
          const { createWorker } = Tesseract;
          const worker = await createWorker();
          await worker.loadLanguage('eng');
          await worker.initialize('eng');
          const { data: { text } } = await worker.recognize('$imageUrl');
          await worker.terminate();
          return text;
        } catch (error) {
          throw error;
        }
      })()
    ''';

    // Call the JavaScript function
    js.context.callMethod('eval', [jsCode]).then((result) {
      completer.complete(result.toString());
    }).catchError((error) {
      completer.completeError('OCR failed: $error');
    });

    return completer.future;
  }
}
