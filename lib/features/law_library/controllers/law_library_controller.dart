import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/case_model.dart';
import '../../../data/models/case_model.dart'; // ✨ ADD THIS LINE

class LawLibraryController extends GetxController {
  final searchController = TextEditingController();
  final selectedCategory = 'All'.obs;
  final isLoading = false.obs;
  final cases = <CaseModel>[].obs;
  final filteredCases = <CaseModel>[].obs;

  final categories = [
    'All',
    'Criminal Law',
    'Civil Law',
    'Constitutional Law',
    'Corporate Law',
    'Family Law',
  ];

  @override
  void onInit() {
    super.onInit();
    loadCases();
  }

  Future<void> loadCases() async {
    isLoading.value = true;

    // Mock data
    await Future.delayed(const Duration(seconds: 1));

    cases.value = [
      CaseModel(
        id: '1',
        title: 'Indian Penal Code (IPC), 1860',
        description:
            'The main criminal code of India that defines crimes and punishments',
        category: 'Criminal Law',
        court: 'Supreme Court of India',
        date: DateTime(1860, 10, 6),
        tags: ['IPC', 'Criminal', 'Penal Code'],
      ),
      CaseModel(
        id: '2',
        title: 'Constitution of India, 1950',
        description:
            'The supreme law of India that establishes fundamental rights and duties',
        category: 'Constitutional Law',
        court: 'Constituent Assembly',
        date: DateTime(1950, 1, 26),
        tags: ['Constitution', 'Fundamental Rights'],
      ),
      CaseModel(
        id: '3',
        title: 'Hindu Marriage Act, 1955',
        description: 'Codifies the law relating to marriage among Hindus',
        category: 'Family Law',
        court: 'Parliament of India',
        date: DateTime(1955, 5, 18),
        tags: ['Marriage', 'Family', 'Hindu Law'],
      ),
      CaseModel(
        id: '4',
        title: 'Companies Act, 2013',
        description: 'Consolidates and amends the law relating to companies',
        category: 'Corporate Law',
        court: 'Parliament of India',
        date: DateTime(2013, 8, 29),
        tags: ['Corporate', 'Companies', 'Business'],
      ),
    ];

    filteredCases.value = cases;
    isLoading.value = false;
  }

  void filterByCategory(String category) {
    selectedCategory.value = category;

    if (category == 'All') {
      filteredCases.value = cases;
    } else {
      filteredCases.value = cases.where((c) => c.category == category).toList();
    }
  }

  void searchCases(String query) {
    if (query.isEmpty) {
      filteredCases.value = selectedCategory.value == 'All'
          ? cases
          : cases.where((c) => c.category == selectedCategory.value).toList();
      return;
    }

    filteredCases.value = cases.where((c) {
      return c.title.toLowerCase().contains(query.toLowerCase()) ||
          c.description.toLowerCase().contains(query.toLowerCase()) ||
          c.tags.any((tag) => tag.toLowerCase().contains(query.toLowerCase()));
    }).toList();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
