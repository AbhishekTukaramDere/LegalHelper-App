import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/document_model.dart';

class DocumentsController extends GetxController {
  final searchController = TextEditingController();
  final selectedCategory = 'All'.obs;
  final isLoading = false.obs;
  final documents = <DocumentModel>[].obs;
  final filteredDocuments = <DocumentModel>[].obs;

  final categories = [
    'All',
    'Rent Agreement',
    'Affidavit',
    'Partnership Deed',
    'Will',
    'Power of Attorney',
  ];

  @override
  void onInit() {
    super.onInit();
    loadDocuments();
  }

  Future<void> loadDocuments() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));

    documents.value = [
      DocumentModel(
        id: '1',
        title: 'Rent Agreement Template',
        description: 'Standard rental agreement for residential properties',
        category: 'Rent Agreement',
        fileType: 'PDF',
        downloadCount: 1234,
      ),
      DocumentModel(
        id: '2',
        title: 'General Affidavit',
        description: 'General purpose affidavit template',
        category: 'Affidavit',
        fileType: 'DOCX',
        downloadCount: 856,
      ),
      DocumentModel(
        id: '3',
        title: 'Partnership Deed',
        description: 'Partnership agreement for business entities',
        category: 'Partnership Deed',
        fileType: 'PDF',
        isPremium: true,
        downloadCount: 432,
      ),
      DocumentModel(
        id: '4',
        title: 'Last Will and Testament',
        description: 'Legal will document template',
        category: 'Will',
        fileType: 'PDF',
        isPremium: true,
        downloadCount: 678,
      ),
      DocumentModel(
        id: '5',
        title: 'Power of Attorney',
        description: 'General power of attorney document',
        category: 'Power of Attorney',
        fileType: 'DOCX',
        downloadCount: 543,
      ),
    ];

    filteredDocuments.value = documents;
    isLoading.value = false;
  }

  void filterByCategory(String category) {
    selectedCategory.value = category;

    if (category == 'All') {
      filteredDocuments.value = documents;
    } else {
      filteredDocuments.value = documents
          .where((d) => d.category == category)
          .toList();
    }
  }

  void searchDocuments(String query) {
    if (query.isEmpty) {
      filteredDocuments.value = selectedCategory.value == 'All'
          ? documents
          : documents
                .where((d) => d.category == selectedCategory.value)
                .toList();
      return;
    }

    filteredDocuments.value = documents.where((d) {
      return d.title.toLowerCase().contains(query.toLowerCase()) ||
          d.description.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  void downloadDocument(DocumentModel document) {
    if (document.isPremium) {
      Get.snackbar(
        'Premium Content',
        'Please upgrade to premium to download this document',
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.snackbar(
        'Downloading',
        'Downloading ${document.title}...',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
