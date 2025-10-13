import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/services/gemini_service.dart';
import '../../../data/models/chat_message_model.dart';
import '../../../core/services/storage_service.dart';

class AIChatController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  final GeminiService _geminiService =
      GeminiService(); // Use Gemini instead of OpenAI
  final messageController = TextEditingController();

  final messages = <ChatMessage>[].obs;
  final isLoading = false.obs;
  final selectedLanguage = 'en'.obs;
  final scrollController = ScrollController();

  @override
  void onInit() async {
    super.onInit();

    selectedLanguage.value = _storageService.selectedLanguage;

    _addWelcomeMessage();
  }

  void _addWelcomeMessage() {
    final welcomeText = selectedLanguage.value == 'en'
        ? 'Hello! I\'m your AI Legal Assistant. How can I help you today?'
        : 'नमस्कार! मी तुमचा AI कायदेशीर सहाय्यक आहे. आज मी तुम्हाला कशी मदत करू शकतो?';

    messages.add(
      ChatMessage(
        id: DateTime.now().toString(),
        text: welcomeText,
        isUser: false,
        timestamp: DateTime.now(),
        language: selectedLanguage.value,
      ),
    );
  }

  Future<void> sendMessage() async {
    if (messageController.text.trim().isEmpty) return;

    final userMessage = messageController.text.trim();
    messageController.clear();

    // Add user message
    messages.add(
      ChatMessage(
        id: DateTime.now().toString(),
        text: userMessage,
        isUser: true,
        timestamp: DateTime.now(),
        language: selectedLanguage.value,
      ),
    );

    _scrollToBottom();

    // Get AI response from Gemini
    isLoading.value = true;

    try {
      final aiResponse = await _geminiService.getResponse(userMessage);

      messages.add(
        ChatMessage(
          id: DateTime.now().toString(),
          text: aiResponse,
          isUser: false,
          timestamp: DateTime.now(),
          language: selectedLanguage.value,
        ),
      );
    } catch (e) {
      messages.add(
        ChatMessage(
          id: DateTime.now().toString(),
          text: 'Sorry, I encountered an error. Please try again.',
          isUser: false,
          timestamp: DateTime.now(),
          language: selectedLanguage.value,
        ),
      );
    } finally {
      isLoading.value = false;
      _scrollToBottom();
    }
  }

  void toggleLanguage() {
    selectedLanguage.value = selectedLanguage.value == 'en' ? 'mr' : 'en';
    _storageService.setLanguage(selectedLanguage.value);

    Get.snackbar(
      'Language Changed',
      'Language switched to ${selectedLanguage.value == "en" ? "English" : "Marathi"}',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );

    // Update welcome message
  //   _addWelcomeMessage();
  // }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void clearChat() {
    messages.clear();
    _addWelcomeMessage();
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
