import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/lawyer_model.dart';

class LawyerDirectoryController extends GetxController {
  final searchController = TextEditingController();
  final isLoading = false.obs;
  final lawyers = <LawyerModel>[].obs;
  final filteredLawyers = <LawyerModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadLawyers();
  }

  Future<void> loadLawyers() async {
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));

    lawyers.value = [
      LawyerModel(
        id: '1',
        name: 'Adv. Rajesh Kumar',
        specialization: 'Criminal Law',
        city: 'Mumbai',
        experience: 15,
        rating: 4.8,
        cases: 245,
      ),
      LawyerModel(
        id: '2',
        name: 'Adv. Priya Sharma',
        specialization: 'Family Law',
        city: 'Delhi',
        experience: 10,
        rating: 4.6,
        cases: 178,
      ),
      LawyerModel(
        id: '3',
        name: 'Adv. Amit Patel',
        specialization: 'Corporate Law',
        city: 'Pune',
        experience: 12,
        rating: 4.9,
        cases: 312,
      ),
      LawyerModel(
        id: '4',
        name: 'Adv. Sneha Desai',
        specialization: 'Civil Law',
        city: 'Bangalore',
        experience: 8,
        rating: 4.5,
        cases: 156,
      ),
    ];

    filteredLawyers.value = lawyers;
    isLoading.value = false;
  }

  void searchLawyers(String query) {
    if (query.isEmpty) {
      filteredLawyers.value = lawyers;
      return;
    }

    filteredLawyers.value = lawyers.where((l) {
      return l.name.toLowerCase().contains(query.toLowerCase()) ||
          l.specialization.toLowerCase().contains(query.toLowerCase()) ||
          l.city.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
