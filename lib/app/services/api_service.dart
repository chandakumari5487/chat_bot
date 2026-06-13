import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/error/app_exceptions.dart';
import '../utils/api_key_config.dart';

class ApiService {
  Future<String> askGemini({
    required String document,
    required String question,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse(ApiKeyConfig.url),
            headers: {
              'Content-Type': 'application/json',
              'x-goog-api-key': ApiKeyConfig.apiKey,
            },
            body: jsonEncode({
              "contents": [
                {
                  "parts": [
                    {
                      "text": """
You are a strict document-only assistant.
RULES:
1. Only answer from document
2. Do not use outside knowledge

DOCUMENT:
$document

QUESTION:
$question
""",
                    },
                  ],
                },
              ],
            }),
          )
          .timeout(const Duration(seconds: 20));
      if (response.statusCode != 200) {
        throw Exception(response.body);
      }
      final data = jsonDecode(response.body);
      return data['candidates'][0]['content']['parts'][0]['text'];
    } catch (e) {
      throw Exception(AppError.message(e));
    }
  }
}
