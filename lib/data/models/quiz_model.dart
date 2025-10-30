// lib/data/models/quiz_model.dart
import 'package:flutter/material.dart';

enum QuizDifficulty { beginner, intermediate, advanced }

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });
}

class QuizTest {
  final String id;
  final String title;
  final String description;
  final QuizDifficulty difficulty;
  final List<QuizQuestion> questions;
  final IconData icon;

  QuizTest({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.questions,
    required this.icon,
  });
}

class QuizResult {
  final QuizTest test;
  final Map<int, int> selectedAnswers;
  final int score;
  final int totalQuestions;
  final Duration timeTaken;

  QuizResult({
    required this.test,
    required this.selectedAnswers,
    required this.score,
    required this.totalQuestions,
    required this.timeTaken,
  });

  double get percentage => (score / totalQuestions) * 100;
  bool get isPass => percentage >= 60;
}
