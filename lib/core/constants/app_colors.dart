import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary – Purple
  static const Color primary = Color(0xFF7C6BC4);
  static const Color primaryDark = Color(0xFF5A4DA0);
  static const Color primaryLight = Color(0xFFEDE9F9);

  // Accent – Blue
  static const Color accent = Color(0xFF2563EB);
  static const Color accentDark = Color(0xFF1D4ED8);
  static const Color accentLight = Color(0xFFDBEAFE);

  // Semantic
  static const Color success = Color(0xFF22C55E);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);

  // Neutrals
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF9FAFB);
  static const Color surfaceVariant = Color(0xFFF3F4F6);

  // Text
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textHint = Color(0xFF9CA3AF);
  static const Color textDisabled = Color(0xFFD1D5DB);

  // Border
  static const Color border = Color(0xFFE5E7EB);
  static const Color borderFocused = primary;

  // Chip status
  static const Color chipActive = Color(0xFFDCFCE7);
  static const Color chipActiveText = Color(0xFF166534);
  static const Color chipSold = Color(0xFFFEE2E2);
  static const Color chipSoldText = Color(0xFF991B1B);

  // Chat
  static const Color chatBubbleSent = accent;
  static const Color chatBubbleReceived = Color(0xFFF3F4F6);
  static const Color chatSafetyBanner = Color(0xFFEFF6FF);
  static const Color chatSafetyBannerBorder = Color(0xFFBFDBFE);
}
