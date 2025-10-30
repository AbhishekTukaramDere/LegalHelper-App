// lib/features/quiz/views/quiz_test_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/features/quiz/controllers/quiz_controller.dart';
import 'package:legal_helper/features/quiz/widgets/question_card.dart';

class QuizTestScreen extends GetView<QuizController> {
  const QuizTestScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final result = await Get.defaultDialog<bool>(
          title: 'Exit Quiz?',
          middleText:
              'Are you sure you want to exit? Your progress will be lost.',
          textConfirm: 'Exit',
          textCancel: 'Cancel',
          confirmTextColor: AppColors.textWhite,
          onConfirm: () => Get.back(result: true),
          onCancel: () => Get.back(result: false),
        );
        return result ?? false;
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          title: Obx(() => Text(controller.currentTest.value?.title ?? 'Quiz')),
          backgroundColor: controller.selectedDifficulty.value.color,
          foregroundColor: AppColors.textWhite,
          actions: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Obx(
                  () => Text(
                    controller.timerText,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: Obx(
          () {
            final test = controller.currentTest.value;
            if (test == null) {
              return const Center(child: Text('No test selected.'));
            }
            final question = controller.currentQuestion;
            if (question == null) {
              return const Center(child: Text('Loading question...'));
            }

            final totalQuestions = test.questions.length;
            final questionIndex = controller.currentQuestionIndex.value;

            return Column(
              children: [
                LinearProgressIndicator(
                  value: (questionIndex + 1) / totalQuestions,
                  backgroundColor: Theme.of(context).dividerColor,
                  color: controller.selectedDifficulty.value.color,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Question ${questionIndex + 1}/$totalQuestions',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextButton(
                        onPressed: controller.submitTest,
                        child: const Text('Submit'),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: QuestionCard(
                      question: question,
                      selectedOptionIndex:
                          controller.selectedAnswers[questionIndex],
                      onOptionSelected: (index) {
                        controller.selectAnswer(index);
                      },
                    ),
                  ),
                ),
                _buildNavigation(context, questionIndex, totalQuestions),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildNavigation(
      BuildContext context, int questionIndex, int totalQuestions) {
    final bool isFirst = questionIndex == 0;
    final bool isLast = questionIndex == totalQuestions - 1;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.black.withOpacity(0.3)
                : Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          OutlinedButton(
            onPressed: isFirst ? null : controller.previousQuestion,
            child: const Row(
              children: [
                Icon(Icons.arrow_back),
                SizedBox(width: 8),
                Text('Previous'),
              ],
            ),
          ),
          if (isLast)
            ElevatedButton(
              onPressed: controller.submitTest,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
              ),
              child: const Row(
                children: [
                  Text('Submit Test'),
                  SizedBox(width: 8),
                  Icon(Icons.check_circle),
                ],
              ),
            )
          else
            ElevatedButton(
              onPressed: controller.nextQuestion,
              child: const Row(
                children: [
                  Text('Next'),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
