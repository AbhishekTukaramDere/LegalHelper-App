import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  static const String _apiKey = "AIzaSyApAqrpMEfKSkNebxmYG4Vlh50LoUMyPVQ";
  static const String _modelName = "models/gemini-2.5-flash";

  Future<String> getResponse(String userMessage,
      {String language = 'mr'}) async {
    try {
      final systemPrompt = _getSystemPrompt(language);

      final url =
          "https://generativelanguage.googleapis.com/v1/$_modelName:generateContent?key=$_apiKey";

      final response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "contents": [
            {
              "role": "user",
              "parts": [
                {"text": "$systemPrompt\n\n$userMessage"}
              ]
            }
          ],
          "generationConfig": {
            "temperature": 0.7,
            "topP": 0.95,
            "topK": 40,
            "maxOutputTokens": 2048, // Increased from 800
            "candidateCount": 1
          },
          "safetySettings": [
            {"category": "HARM_CATEGORY_HARASSMENT", "threshold": "BLOCK_NONE"},
            {
              "category": "HARM_CATEGORY_HATE_SPEECH",
              "threshold": "BLOCK_NONE"
            },
            {
              "category": "HARM_CATEGORY_SEXUALLY_EXPLICIT",
              "threshold": "BLOCK_NONE"
            },
            {
              "category": "HARM_CATEGORY_DANGEROUS_CONTENT",
              "threshold": "BLOCK_NONE"
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data == null) {
          return "❌ Received null response from Gemini";
        }

        final candidates = data['candidates'];
        if (candidates == null || candidates.isEmpty) {
          return "❌ No candidates in response. Full response: ${data.toString()}";
        }

        final candidate = candidates[0];
        final content = candidate['content'];

        if (content == null) {
          return "❌ No content in candidate: ${candidate.toString()}";
        }

        final parts = content['parts'];
        if (parts == null || parts.isEmpty) {
          final safetyRatings = candidate['safetyRatings'];
          return "❌ No parts in content. Safety ratings: ${safetyRatings.toString()}";
        }

        final text = parts[0]['text'];
        if (text == null || text.isEmpty) {
          return "❌ No text in parts: ${parts[0].toString()}";
        }

        // Check if response was truncated
        final finishReason = candidate['finishReason'];
        if (finishReason == 'MAX_TOKENS') {
          return "$text\n\n⚠️ (Response was truncated due to length limit)";
        }

        return text;
      } else {
        final errorData = jsonDecode(response.body);
        return "❌ Gemini Error ${response.statusCode}: ${errorData.toString()}";
      }
    } catch (e, stackTrace) {
      return "❌ Gemini encountered an error: ${e.toString()}\n\nStack trace: ${stackTrace.toString()}";
    }
  }

  String _getSystemPrompt(String language) {
    if (language == 'en') {
      return """तुम्ही भारतीय कायद्याविषयी मदत करणारा AI सहाय्यक आहात. विशेषतः:
- भारतीय दंड संहिता (IPC)
- भारतीय संविधान आणि मूलभूत हक्क
- दंड आणि नागरी कायदे
- कौटुंबिक कायदे (लग्न, घटस्फोट, पालकत्व)
- मालमत्ता कायदे
- ग्राहक हक्क
- मजुरी कायदे

मराठीत स्पष्ट, अचूक आणि उपयोगी माहिती द्या. नेहमी वापरकर्त्यांना विशेष सल्ल्यासाठी पात्र वकीलांचा सल्ला घेण्याची आठवण करून द्या.""";
    } else {
      return """You are a helpful AI Legal Assistant for Indian law, specializing in:
- Indian Penal Code (IPC)
- Indian Constitution and Fundamental Rights
- Criminal and Civil Law
- Family Law (Marriage, Divorce, Custody)
- Property Law
- Consumer Rights
- Labour Laws

Provide clear, accurate, and helpful legal information. Always remind users to consult a qualified lawyer for specific legal advice.""";
    }
  }
}
