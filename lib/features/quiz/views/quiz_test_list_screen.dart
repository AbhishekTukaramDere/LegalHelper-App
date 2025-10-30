// lib/features/quiz/views/quiz_test_list_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/features/quiz/controllers/quiz_controller.dart';
import 'package:legal_helper/features/quiz/widgets/test_card.dart';

class QuizTestListScreen extends GetView<QuizController> {
  const QuizTestListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Obx(
            () => Text('${controller.selectedDifficulty.value.title} Tests')),
        backgroundColor: controller.selectedDifficulty.value.color,
        foregroundColor: AppColors.textWhite,
      ),
      body: Obx(
        () => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.filteredTests.length,
          itemBuilder: (context, index) {
            final test = controller.filteredTests[index];
            return TestCard(
              test: test,
              onTap: () => controller.selectTest(test),
            );
          },
        ),
      ),
    );
  }
}
