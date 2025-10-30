// File: /lib/features/documents/controllers/documents_controller.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/document_model.dart';
import '../../../core/constants/app_colors.dart'; // For snackbar

class DocumentsController extends GetxController {
  final searchController = TextEditingController();
  final selectedCategory = 'All'.obs;
  final isLoading = false.obs;
  final documents = <DocumentModel>[].obs; // Holds all loaded documents
  final filteredDocuments = <DocumentModel>[].obs; // Holds documents to display

  // Expanded categories
  final categories = [
    'All',
    'Rent Agreement',
    'Affidavit',
    'Partnership Deed',
    'Will',
    'Power of Attorney',
    'Business',
    'Legal Notice',
    'Personal',
  ];

  @override
  void onInit() {
    super.onInit();
    loadDocuments();
  }

  Future<void> loadDocuments() async {
    isLoading.value = true;
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));
    // Hardcoded data with 25+ templates
    documents.value = [
      // Rent Agreements (4)
      DocumentModel(
          id: '1',
          title: 'Residential Rent Agreement',
          description: 'Standard 11-month rental agreement for houses/flats.',
          category: 'Rent Agreement',
          fileType: 'PDF',
          downloadCount: 1234),
      DocumentModel(
          id: '2',
          title: 'Commercial Lease Agreement',
          description: 'Lease agreement for office spaces or shops.',
          category: 'Rent Agreement',
          fileType: 'DOCX',
          downloadCount: 950,
          isPremium: true),
      DocumentModel(
          id: '3',
          title: 'Room Rental Agreement',
          description: 'Agreement for renting a single room within a property.',
          category: 'Rent Agreement',
          fileType: 'DOCX',
          downloadCount: 780),
      DocumentModel(
          id: '4',
          title: 'Lease Renewal Agreement',
          description: 'Template to extend an existing lease period.',
          category: 'Rent Agreement',
          fileType: 'PDF',
          downloadCount: 520),

      // Affidavits (5)
      DocumentModel(
          id: '5',
          title: 'General Affidavit',
          description: 'General purpose affidavit for sworn statements.',
          category: 'Affidavit',
          fileType: 'DOCX',
          downloadCount: 856),
      DocumentModel(
          id: '6',
          title: 'Affidavit of Name Change',
          description: 'Sworn statement for legally changing one\'s name.',
          category: 'Affidavit',
          fileType: 'PDF',
          downloadCount: 610),
      DocumentModel(
          id: '7',
          title: 'Affidavit of Income',
          description: 'Declaration of income for various legal purposes.',
          category: 'Affidavit',
          fileType: 'DOCX',
          downloadCount: 720),
      DocumentModel(
          id: '8',
          title: 'Affidavit of Address Proof',
          description: 'Statement confirming residential address.',
          category: 'Affidavit',
          fileType: 'PDF',
          downloadCount: 980),
      DocumentModel(
          id: '9',
          title: 'Affidavit for Lost Document',
          description: 'Declaration regarding loss of an important document.',
          category: 'Affidavit',
          fileType: 'DOCX',
          downloadCount: 450,
          isPremium: true),

      // Partnership Deeds (3)
      DocumentModel(
          id: '10',
          title: 'General Partnership Deed',
          description: 'Basic partnership agreement for business entities.',
          category: 'Partnership Deed',
          fileType: 'PDF',
          isPremium: true,
          downloadCount: 432),
      DocumentModel(
          id: '11',
          title: 'Limited Liability Partnership (LLP) Agreement',
          description: 'Agreement structure for LLPs in India.',
          category: 'Partnership Deed',
          fileType: 'DOCX',
          isPremium: true,
          downloadCount: 310),
      DocumentModel(
          id: '12',
          title: 'Partnership Dissolution Deed',
          description: 'Agreement to formally dissolve a partnership.',
          category: 'Partnership Deed',
          fileType: 'PDF',
          downloadCount: 250),

      // Wills (3)
      DocumentModel(
          id: '13',
          title: 'Simple Last Will and Testament',
          description: 'Basic legal will document template.',
          category: 'Will',
          fileType: 'PDF',
          isPremium: true,
          downloadCount: 678),
      DocumentModel(
          id: '14',
          title: 'Will with Testamentary Trust',
          description: 'Will including provisions for creating a trust.',
          category: 'Will',
          fileType: 'DOCX',
          isPremium: true,
          downloadCount: 350),
      DocumentModel(
          id: '15',
          title: 'Living Will / Advance Directive',
          description: 'Specifies healthcare wishes if incapacitated.',
          category: 'Will',
          fileType: 'PDF',
          downloadCount: 590),

      // Power of Attorney (4)
      DocumentModel(
          id: '16',
          title: 'General Power of Attorney (GPA)',
          description: 'Grants broad powers to an agent.',
          category: 'Power of Attorney',
          fileType: 'DOCX',
          downloadCount: 543),
      DocumentModel(
          id: '17',
          title: 'Special Power of Attorney (SPA)',
          description: 'Grants specific, limited powers to an agent.',
          category: 'Power of Attorney',
          fileType: 'PDF',
          downloadCount: 710),
      DocumentModel(
          id: '18',
          title: 'Durable Power of Attorney for Healthcare',
          description:
              'Agent makes healthcare decisions if principal is unable.',
          category: 'Power of Attorney',
          fileType: 'DOCX',
          downloadCount: 480),
      DocumentModel(
          id: '19',
          title: 'Power of Attorney Revocation',
          description: 'Form to cancel a previously granted POA.',
          category: 'Power of Attorney',
          fileType: 'PDF',
          downloadCount: 320),

      // Business (4)
      DocumentModel(
          id: '20',
          title: 'Non-Disclosure Agreement (NDA)',
          description: 'Standard confidentiality agreement.',
          category: 'Business',
          fileType: 'DOCX',
          downloadCount: 1150,
          isPremium: true),
      DocumentModel(
          id: '21',
          title: 'Freelance Contract Agreement',
          description: 'Agreement for hiring independent contractors.',
          category: 'Business',
          fileType: 'PDF',
          downloadCount: 980),
      DocumentModel(
          id: '22',
          title: 'Memorandum of Understanding (MoU)',
          description: 'Outlines the terms of a mutual agreement.',
          category: 'Business',
          fileType: 'DOCX',
          downloadCount: 810),
      DocumentModel(
          id: '23',
          title: 'Consulting Agreement',
          description: 'Contract for providing consulting services.',
          category: 'Business',
          fileType: 'PDF',
          downloadCount: 650,
          isPremium: true),

      // Legal Notices (3)
      DocumentModel(
          id: '24',
          title: 'Legal Notice for Recovery of Dues',
          description: 'Formal notice demanding payment of outstanding money.',
          category: 'Legal Notice',
          fileType: 'DOCX',
          downloadCount: 1050),
      DocumentModel(
          id: '25',
          title: 'Legal Notice for Cheque Bounce',
          description:
              'Notice under Section 138 of the Negotiable Instruments Act.',
          category: 'Legal Notice',
          fileType: 'PDF',
          downloadCount: 920,
          isPremium: true),
      DocumentModel(
          id: '26',
          title: 'Legal Notice for Property Dispute',
          description: 'Notice regarding a disagreement over property rights.',
          category: 'Legal Notice',
          fileType: 'DOCX',
          downloadCount: 760),

      // Personal (2)
      DocumentModel(
          id: '27',
          title: 'Gift Deed Template',
          description:
              'Document for legally gifting movable or immovable property.',
          category: 'Personal',
          fileType: 'PDF',
          downloadCount: 680),
      DocumentModel(
          id: '28',
          title: 'Loan Agreement (Personal)',
          description:
              'Simple agreement for personal loans between individuals.',
          category: 'Personal',
          fileType: 'DOCX',
          downloadCount: 880),
    ];
    // Initially, show all documents
    filteredDocuments.value = documents;
    isLoading.value = false;
  }

  // Filter documents by selected category
  void filterByCategory(String category) {
    selectedCategory.value = category;
    _applyFiltersAndSearch();
  }

  // Filter documents based on search query
  void searchDocuments(String query) {
    // No need to set controller.searchQuery.value, the TextEditingController handles it
    _applyFiltersAndSearch();
  }

  // Combined filter and search logic
  void _applyFiltersAndSearch() {
    final query = searchController.text.toLowerCase().trim();
    final category = selectedCategory.value;

    filteredDocuments.value = documents.where((doc) {
      final matchesCategory = (category == 'All' || doc.category == category);
      final matchesSearch = query.isEmpty ||
          doc.title.toLowerCase().contains(query) ||
          doc.description.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  // Handle document download action
  void downloadDocument(DocumentModel document) {
    // Simulate download or show premium message
    if (document.isPremium) {
      Get.snackbar(
        'Premium Template',
        'Upgrade your plan to download "${document.title}".',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primaryGold,
        colorText: AppColors.textWhite,
        icon: const Icon(Icons.star, color: AppColors.textWhite),
      );
    } else {
      // In a real app, initiate the download here
      Get.snackbar(
        'Download Started',
        'Downloading "${document.title}" (${document.fileType})...',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.success,
        colorText: AppColors.textWhite,
        icon: const Icon(Icons.download_done, color: AppColors.textWhite),
      );
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
