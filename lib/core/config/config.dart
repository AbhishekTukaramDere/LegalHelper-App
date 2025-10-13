// lib/core/config/config.dart
class Config {
  // ⚠️ SECURITY: In production, NEVER store API keys in client code!
  // This should be moved to a backend API that proxies requests to Gemini
  // For development only:
  static const String geminiApiKey = String.fromEnvironment(
    'GEMINI_API_KEY',
    defaultValue: '', // Leave empty in code
  );

  static const String geminiModelName = "models/gemini-2.0-flash-exp";

  // Rate limiting
  static const int maxMessagesPerMinute = 10;
  static const int maxConversationHistory = 10;

  // Message constraints
  static const int minMessageLength = 2;
  static const int maxMessageLength = 1000;

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration connectionTimeout = Duration(seconds: 10);

  // Storage keys
  static const String chatMessagesKey = 'chat_messages';
  static const String languageKey = 'selected_language';

  // Check if API key is configured
  static bool get isApiKeyConfigured =>
      geminiApiKey.isNotEmpty &&
      geminiApiKey != 'AIzaSyApAqrpMEfKSkNebxmYG4Vlh50LoUMyPVQ';
}
