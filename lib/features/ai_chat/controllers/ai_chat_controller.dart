import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/chat_message_model.dart';
import '../../../core/services/storage_service.dart';

class AIChatController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  final messageController = TextEditingController();

  final messages = <ChatMessage>[].obs;
  final isLoading = false.obs;
  final selectedLanguage = 'en'.obs;
  final scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    selectedLanguage.value = _storageService.selectedLanguage;
    _addWelcomeMessage();
  }

  void _addWelcomeMessage() {
    messages.add(
      ChatMessage(
        id: DateTime.now().toString(),
        text: 'Hello! I\'m your AI Legal Assistant. How can I help you today?',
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

    // Simulate AI response
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));

    // Mock AI response
    final aiResponse = _generateMockResponse(userMessage);

    messages.add(
      ChatMessage(
        id: DateTime.now().toString(),
        text: aiResponse,
        isUser: false,
        timestamp: DateTime.now(),
        language: selectedLanguage.value,
      ),
    );

    isLoading.value = false;
    _scrollToBottom();
  }

  String _generateMockResponse(String query) {
    if (query.toLowerCase().contains('ipc') ||
        query.toLowerCase().contains('penal')) {
      return 'The Indian Penal Code (IPC) is the main criminal code of India. It was drafted in 1860 and came into force in 1862. Would you like to know about any specific section?';
    } else if (query.toLowerCase().contains('right')) {
      return 'Under the Indian Constitution, fundamental rights are guaranteed under Articles 12-35. These include Right to Equality, Right to Freedom, Right against Exploitation, and more. Which right would you like to learn about?';
    } else if (query.toLowerCase().contains('divorce')) {
      return 'Divorce in India is governed by various personal laws depending on religion. Under Hindu Marriage Act 1955, grounds for divorce include adultery, cruelty, desertion, conversion, mental disorder, etc. Would you like detailed information?';
    } else {
      return 'I understand you\'re asking about "$query". I can help you with legal information, case law, IPC sections, constitutional rights, and more. Please provide more specific details so I can assist you better.';
    }
  }

  void toggleLanguage() {
    selectedLanguage.value = selectedLanguage.value == 'en' ? 'mr' : 'en';
    _storageService.setLanguage(selectedLanguage.value);

    Get.snackbar(
      'Language Changed',
      'Language switched to ${selectedLanguage.value == "en" ? "English" : "Marathi"}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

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
