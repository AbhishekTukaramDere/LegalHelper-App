import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  final String password;

  const PasswordStrengthIndicator({
    super.key,
    required this.password,
  });

  PasswordStrength _calculateStrength(String password) {
    if (password.isEmpty) return PasswordStrength.none;
    if (password.length < 6) return PasswordStrength.weak;

    int score = 0;

    // Length check
    if (password.length >= 8) score++;
    if (password.length >= 12) score++;

    // Contains lowercase
    if (password.contains(RegExp(r'[a-z]'))) score++;

    // Contains uppercase
    if (password.contains(RegExp(r'[A-Z]'))) score++;

    // Contains number
    if (password.contains(RegExp(r'[0-9]'))) score++;

    // Contains special character
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) score++;

    if (score <= 2) return PasswordStrength.weak;
    if (score <= 4) return PasswordStrength.medium;
    return PasswordStrength.strong;
  }

  @override
  Widget build(BuildContext context) {
    final strength = _calculateStrength(password);

    if (strength == PasswordStrength.none) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _buildStrengthBar(0, strength),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: _buildStrengthBar(1, strength),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: _buildStrengthBar(2, strength),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(
              _getStrengthIcon(strength),
              size: 16,
              color: _getStrengthColor(strength),
            ),
            const SizedBox(width: 8),
            Text(
              _getStrengthText(strength),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _getStrengthColor(strength),
              ),
            ),
          ],
        ),
        if (strength != PasswordStrength.strong) ...[
          const SizedBox(height: 8),
          Text(
            _getStrengthTip(strength),
            style: TextStyle(
              fontSize: 11,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStrengthBar(int index, PasswordStrength strength) {
    bool isActive = false;
    Color color = AppColors.textTertiary;

    switch (strength) {
      case PasswordStrength.weak:
        isActive = index == 0;
        color = AppColors.error;
        break;
      case PasswordStrength.medium:
        isActive = index <= 1;
        color = AppColors.warning;
        break;
      case PasswordStrength.strong:
        isActive = true;
        color = AppColors.success;
        break;
      case PasswordStrength.none:
        break;
    }

    return Container(
      height: 4,
      decoration: BoxDecoration(
        color: isActive ? color : Theme.of(context).dividerColor,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Color _getStrengthColor(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return AppColors.error;
      case PasswordStrength.medium:
        return AppColors.warning;
      case PasswordStrength.strong:
        return AppColors.success;
      case PasswordStrength.none:
        return AppColors.textTertiary;
    }
  }

  IconData _getStrengthIcon(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return Icons.error_outline;
      case PasswordStrength.medium:
        return Icons.shield_outlined;
      case PasswordStrength.strong:
        return Icons.verified_user;
      case PasswordStrength.none:
        return Icons.info_outline;
    }
  }

  String _getStrengthText(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return 'Weak Password';
      case PasswordStrength.medium:
        return 'Medium Password';
      case PasswordStrength.strong:
        return 'Strong Password';
      case PasswordStrength.none:
        return '';
    }
  }

  String _getStrengthTip(PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return 'Use 8+ characters with uppercase, numbers & symbols';
      case PasswordStrength.medium:
        return 'Add special characters for better security';
      case PasswordStrength.strong:
        return '';
      case PasswordStrength.none:
        return '';
    }
  }
}

enum PasswordStrength {
  none,
  weak,
  medium,
  strong,
}
