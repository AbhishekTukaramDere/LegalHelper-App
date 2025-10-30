// lib/features/quiz/views/quiz_home_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/quiz_model.dart';
import 'package:legal_helper/features/quiz/controllers/quiz_controller.dart';
import 'package:legal_helper/features/quiz/widgets/difficulty_card.dart';

class QuizHomeScreen extends GetView<QuizController> {
  const QuizHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text('Quiz Home'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.textWhite,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Difficulty',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Choose a level to test your legal knowledge.',
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            const SizedBox(height: 24),
            DifficultyCard(
              difficulty: QuizDifficulty.beginner,
              testCount: 15,
              onTap: () => controller.selectDifficulty(QuizDifficulty.beginner),
            ),
            const SizedBox(height: 16),
            DifficultyCard(
              difficulty: QuizDifficulty.intermediate,
              testCount: 15,
              onTap: () =>
                  controller.selectDifficulty(QuizDifficulty.intermediate),
            ),
            const SizedBox(height: 16),
            DifficultyCard(
              difficulty: QuizDifficulty.advanced,
              testCount: 15,
              onTap: () => controller.selectDifficulty(QuizDifficulty.advanced),
            ),
          ],
        ),
      ),
    );
  }
}
