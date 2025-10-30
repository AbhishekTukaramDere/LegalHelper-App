// File: /Users/abhishekdere/Aniket_Waste/Aniket_new/legal_helper/lib/features/law_library/controllers/law_library_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/case_model.dart';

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
      // Add more mock data below
      CaseModel(
        id: '5',
        title: 'Code of Civil Procedure (CPC), 1908',
        description: 'Governs the procedure followed in civil courts in India.',
        category: 'Civil Law',
        court: 'Parliament of India',
        date: DateTime(1908, 3, 21),
        tags: ['CPC', 'Civil Procedure', 'Courts'],
      ),
      CaseModel(
        id: '6',
        title: 'Indian Evidence Act, 1872',
        description:
            'Consolidates, defines, and amends the law of evidence in India.',
        category: 'Criminal Law', // Also applicable to Civil
        court: 'Imperial Legislative Council',
        date: DateTime(1872, 9, 1),
        tags: ['Evidence', 'Admissibility', 'Proof'],
      ),
      CaseModel(
        id: '7',
        title: 'Right to Information Act (RTI), 2005',
        description:
            'Provides for setting out the practical regime of right to information for citizens.',
        category: 'Constitutional Law',
        court: 'Parliament of India',
        date: DateTime(2005, 10, 12),
        tags: ['RTI', 'Transparency', 'Information'],
      ),
      CaseModel(
        id: '8',
        title: 'Motor Vehicles Act, 1988',
        description:
            'Deals with all aspects of road transport vehicles, permits, and liabilities.',
        category: 'Civil Law', // Can also be Criminal in cases
        court: 'Parliament of India',
        date: DateTime(1988, 10, 14),
        tags: ['Transport', 'Vehicles', 'Accident'],
      ),
      CaseModel(
        id: '9',
        title: 'The Consumer Protection Act, 2019',
        description:
            'An Act to provide for protection of the interests of consumers.',
        category: 'Civil Law',
        court: 'Parliament of India',
        date: DateTime(2019, 8, 9),
        tags: ['Consumer Rights', 'Protection', 'Goods', 'Services'],
      ),
      CaseModel(
        id: '10',
        title: 'Negotiable Instruments Act, 1881',
        description:
            'Relates to promissory notes, bills of exchange and cheques.',
        category: 'Corporate Law', // Often considered commercial/corporate
        court: 'Imperial Legislative Council',
        date: DateTime(1881, 12, 9),
        tags: ['Cheque Bounce', 'Negotiable Instruments', 'Banking'],
      ),
      CaseModel(
        id: '11',
        title: 'Companies Act, 2013',
        description: 'Consolidates and amends the law relating to companies',
        category: 'Corporate Law',
        court: 'Parliament of India',
        date: DateTime(2013, 8, 29),
        tags: ['Corporate', 'Companies', 'Business'],
      ),
      // Add more mock data below
      CaseModel(
        id: '12',
        title: 'Code of Civil Procedure (CPC), 1908',
        description: 'Governs the procedure followed in civil courts in India.',
        category: 'Civil Law',
        court: 'Parliament of India',
        date: DateTime(1908, 3, 21),
        tags: ['CPC', 'Civil Procedure', 'Courts'],
      ),
      CaseModel(
        id: '13',
        title: 'Indian Evidence Act, 1872',
        description:
            'Consolidates, defines, and amends the law of evidence in India.',
        category: 'Criminal Law', // Also applicable to Civil
        court: 'Imperial Legislative Council',
        date: DateTime(1872, 9, 1),
        tags: ['Evidence', 'Admissibility', 'Proof'],
      ),
      CaseModel(
        id: '14',
        title: 'Right to Information Act (RTI), 2005',
        description:
            'Provides for setting out the practical regime of right to information for citizens.',
        category: 'Constitutional Law',
        court: 'Parliament of India',
        date: DateTime(2005, 10, 12),
        tags: ['RTI', 'Transparency', 'Information'],
      ),
      CaseModel(
        id: '14',
        title: 'Motor Vehicles Act, 1988',
        description:
            'Deals with all aspects of road transport vehicles, permits, and liabilities.',
        category: 'Civil Law', // Can also be Criminal in cases
        court: 'Parliament of India',
        date: DateTime(1988, 10, 14),
        tags: ['Transport', 'Vehicles', 'Accident'],
      ),
      CaseModel(
        id: '16',
        title: 'The Consumer Protection Act, 2019',
        description:
            'An Act to provide for protection of the interests of consumers.',
        category: 'Civil Law',
        court: 'Parliament of India',
        date: DateTime(2019, 8, 9),
        tags: ['Consumer Rights', 'Protection', 'Goods', 'Services'],
      ),
      CaseModel(
        id: '17',
        title: 'Negotiable Instruments Act, 1881',
        description:
            'Relates to promissory notes, bills of exchange and cheques.',
        category: 'Corporate Law', // Often considered commercial/corporate
        court: 'Imperial Legislative Council',
        date: DateTime(1881, 12, 9),
        tags: ['Cheque Bounce', 'Negotiable Instruments', 'Banking'],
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
