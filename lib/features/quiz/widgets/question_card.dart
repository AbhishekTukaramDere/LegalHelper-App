import 'package:flutter/material.dart';
import 'package:legal_helper/core/constants/app_colors.dart';
import 'package:legal_helper/data/models/quiz_model.dart';

class QuestionCard extends StatelessWidget {
  final QuizQuestion question;
  final int? selectedOptionIndex;
  final Function(int) onOptionSelected;
  final bool showCorrectAnswer;

  const QuestionCard({
    Key? key,
    required this.question,
    required this.selectedOptionIndex,
    required this.onOptionSelected,
    this.showCorrectAnswer = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.black.withOpacity(0.3)
                : Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question.question,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onBackground,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),
          ...List.generate(question.options.length, (index) {
            return _OptionTile(
              text: question.options[index],
              isSelected: selectedOptionIndex == index,
              onTap: () => onOptionSelected(index),
              showCorrectAnswer: showCorrectAnswer,
              isCorrect: index == question.correctAnswerIndex,
            );
          }),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;
  final bool showCorrectAnswer;
  final bool isCorrect;

  const _OptionTile({
    required this.text,
    required this.isSelected,
    required this.onTap,
    required this.showCorrectAnswer,
    required this.isCorrect,
  });

  @override
  Widget build(BuildContext context) {
    final Color color = _getColor(context);
    final IconData icon = _getIcon();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isSelected
            ? color.withOpacity(0.1)
            : Theme.of(context).colorScheme.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? color : Theme.of(context).dividerColor,
          width: 1.5,
        ),
      ),
      child: ListTile(
        onTap: showCorrectAnswer ? null : onTap,
        leading: Icon(
          icon,
          color: color,
        ),
        title: Text(
          text,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onBackground,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Color _getColor(BuildContext context) {
    if (showCorrectAnswer) {
      if (isCorrect) return AppColors.success;
      if (isSelected && !isCorrect) return AppColors.error;
      return Theme.of(context).dividerColor;
    }
    return isSelected ? AppColors.primaryBlue : Theme.of(context).dividerColor;
  }

  IconData _getIcon() {
    if (showCorrectAnswer) {
      if (isCorrect) return Icons.check_circle;
      if (isSelected && !isCorrect) return Icons.cancel;
      return Icons.radio_button_unchecked;
    }
    return isSelected
        ? Icons.radio_button_checked
        : Icons.radio_button_unchecked;
  }
}
