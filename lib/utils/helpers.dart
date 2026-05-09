import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

String mapAuthError(String code) {
  switch (code) {
    case 'user-not-found': return 'No account found with this email.';
    case 'wrong-password': return 'Incorrect password. Please try again.';
    case 'email-already-in-use': return 'An account already exists with this email.';
    case 'invalid-email': return 'Please enter a valid email address.';
    case 'weak-password': return 'Password must be at least 6 characters.';
    case 'network-request-failed': return 'No internet connection. Please check your network.';
    default: return 'Authentication failed. Please try again.';
  }
}

void showAetherSnackBar(BuildContext context, String message, {bool isError = false}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message, style: const TextStyle(color: AppColors.textPrimary)),
      backgroundColor: AppColors.bgCard,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isError ? AppColors.priorityHigh : AppColors.accentCopper,
          width: 1.5,
        ),
      ),
    ),
  );
}
