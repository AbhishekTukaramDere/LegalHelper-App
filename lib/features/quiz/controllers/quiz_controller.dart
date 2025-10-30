// lib/features/quiz/controllers/quiz_controller.dart
import 'dart:async';

import 'package:legal_helper/core/constants/app_colors.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:legal_helper/data/models/quiz_model.dart';
import 'package:legal_helper/features/quiz/controllers/_quiz_data_factory.dart';
import 'package:legal_helper/routes/app_routes.dart';

class QuizController extends GetxController {
  // --- Data ---
  final List<QuizTest> allTests = [];

  // --- State ---
  final isLoading = false.obs;
  final Rx<QuizDifficulty> selectedDifficulty = QuizDifficulty.beginner.obs;
  final Rx<QuizTest?> currentTest = Rxn<QuizTest>();
  final Rx<QuizResult?> quizResult = Rxn<QuizResult>();
  final RxList<QuizTest> filteredTests = <QuizTest>[].obs;

  // --- Test State ---
  final RxInt currentQuestionIndex = 0.obs;
  final RxMap<int, int> selectedAnswers = <int, int>{}.obs;
  final RxInt timeRemaining = 600.obs; // 10 minutes in seconds
  Timer? _timer;

  // --- Getters ---
  QuizQuestion? get currentQuestion =>
      currentTest.value?.questions[currentQuestionIndex.value];
  String get timerText {
    final minutes = (timeRemaining.value ~/ 60).toString().padLeft(2, '0');
    final seconds = (timeRemaining.value % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  void onInit() {
    super.onInit();
    _loadAllTests();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  void _loadAllTests() {
    isLoading.value = true;
    // Generate all 45 tests (15 per difficulty)
    allTests.addAll(QuizDataFactory.generateTests());
    isLoading.value = false;
  }

  // --- 1. Home Screen ---
  void selectDifficulty(QuizDifficulty difficulty) {
    selectedDifficulty.value = difficulty;
    filteredTests.value =
        allTests.where((test) => test.difficulty == difficulty).toList();
    Get.toNamed(Routes.QUIZ_TEST_LIST);
  }

  // --- 2. Test List Screen ---
  void selectTest(QuizTest test) {
    currentTest.value = test;
    _resetTestState();
    Get.toNamed(Routes.QUIZ_TEST);
    _startTimer();
  }

  // --- 3. Test Screen ---
  void _startTimer() {
    _timer?.cancel();
    timeRemaining.value = 600; // 10 minutes
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeRemaining.value > 0) {
        timeRemaining.value--;
      } else {
        timer.cancel();
        submitTest();
      }
    });
  }

  void selectAnswer(int optionIndex) {
    selectedAnswers[currentQuestionIndex.value] = optionIndex;
  }

  void nextQuestion() {
    if (currentQuestionIndex.value <
        (currentTest.value!.questions.length - 1)) {
      currentQuestionIndex.value++;
    }
  }

  void previousQuestion() {
    if (currentQuestionIndex.value > 0) {
      currentQuestionIndex.value--;
    }
  }

  void submitTest() {
    _timer?.cancel();
    final test = currentTest.value;
    if (test == null) return;

    // Calculate score
    int score = 0;
    for (int i = 0; i < test.questions.length; i++) {
      if (selectedAnswers[i] == test.questions[i].correctAnswerIndex) {
        score++;
      }
    }

    final timeTaken = Duration(seconds: 600 - timeRemaining.value);

    quizResult.value = QuizResult(
      test: test,
      selectedAnswers: Map.from(selectedAnswers),
      score: score,
      totalQuestions: test.questions.length,
      timeTaken: timeTaken,
    );

    Get.offNamed(Routes.QUIZ_RESULT);
  }

  // --- 4. Result Screen ---
  void retakeTest() {
    final test = currentTest.value;
    if (test != null) {
      _resetTestState();
      Get.offNamed(Routes.QUIZ_TEST);
      _startTimer();
    }
  }

  void goHome() {
    _resetTestState();
    currentTest.value = null;
    quizResult.value = null;
    Get.offAllNamed(Routes.QUIZ_HOME);
  }

  void _resetTestState() {
    currentQuestionIndex.value = 0;
    selectedAnswers.clear();
    timeRemaining.value = 600;
    _timer?.cancel();
  }
}

// --- Helper Enum for DifficultyCard ---
extension QuizDifficultyExtension on QuizDifficulty {
  String get title {
    switch (this) {
      case QuizDifficulty.beginner:
        return 'Beginner';
      case QuizDifficulty.intermediate:
        return 'Intermediate';
      case QuizDifficulty.advanced:
        return 'Advanced';
    }
  }

  Color get color {
    switch (this) {
      case QuizDifficulty.beginner:
        return AppColors.success;
      case QuizDifficulty.intermediate:
        return AppColors.warning;
      case QuizDifficulty.advanced:
        return AppColors.error;
    }
  }

  IconData get icon {
    switch (this) {
      case QuizDifficulty.beginner:
        return Icons.school_outlined;
      case QuizDifficulty.intermediate:
        return Icons.leaderboard_outlined;
      case QuizDifficulty.advanced:
        return Icons.emoji_events_outlined;
    }
  }
}
