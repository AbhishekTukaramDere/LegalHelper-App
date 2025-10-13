import 'dart:convert';
import 'package:http/http.dart' as http;

class OpenAIService {
  static const String _apiKey = "AIzaSyApAqrpMEfKSkNebxmYG4Vlh50LoUMyPVQ";
  static const String _baseUrl = "https://api.openai.com/v1/chat/completions";

  Future<String> getResponse(String userMessage,
      {String language = 'en'}) async {
    try {
      final systemPrompt = _getSystemPrompt(language);

      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $_apiKey",
        },
        body: jsonEncode({
          "model": "gpt-3.5-turbo",
          "messages": [
            {"role": "system", "content": systemPrompt},
            {"role": "user", "content": userMessage}
          ],
          "max_tokens": 800,
          "temperature": 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'].trim();
      } else {
        final errorData = jsonDecode(response.body);
        return "I apologize, but I'm having trouble connecting right now. Please try again. (Error: ${response.statusCode})";
      }
    } catch (e) {
      return "I apologize, but I encountered an error: ${e.toString()}. Please check your internet connection and try again.";
    }
  }

  String _getSystemPrompt(String language) {
    if (language == 'mr') {
      return """You are a helpful AI Legal Assistant for Indian law, specializing in:
- Indian Penal Code (IPC)
- Indian Constitution and Fundamental Rights
- Criminal and Civil Law
- Family Law (Marriage, Divorce, Custody)
- Property Law
- Consumer Rights
- Labour Laws

Respond in Marathi language. Provide clear, accurate, and helpful legal information. Always remind users to consult a qualified lawyer for specific legal advice.""";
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
