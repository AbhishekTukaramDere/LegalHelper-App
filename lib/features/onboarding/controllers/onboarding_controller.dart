import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;

  final List<Map<String, dynamic>> pages = [
    {
      'title': 'AI Legal Assistant',
      'description':
          'Get instant answers to your legal questions with our advanced AI companion',
      'icon': Icons.psychology,
    },
    {
      'title': 'Comprehensive Law Library',
      'description':
          'Access thousands of legal documents, acts, and cases at your fingertips',
      'icon': Icons.library_books,
    },
    {
      'title': 'Connect with Experts',
      'description': 'Find verified lawyers and legal professionals near you',
      'icon': Icons.people,
    },
  ];

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
