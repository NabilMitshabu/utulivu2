import 'package:flutter/material.dart';

sealed class AppColors {
  static const accent = Color(0xFFB77A78);
  static const blue = Color(0xFF5B8CFF);
  static const green = Color(0xFF75A84B);
  static const background = Color(0xFFF6F1EF);
  static const backgroundLight = Color(0xFFF7F8FC);
  static const textPrimary = Color(0xFF2E2E2E);
  static const textSecondary = Color(0xFF6B6B6B);
  static const textMuted = Color(0xFF858585);
  static const success = Color(0xFF19B36B);
  static const warning = Color(0xFFE6A817);
  static const error = Color(0xFFE57373);
  static const errorDark = Color(0xFFD32F2F);
  static const errorLight = Color(0xFFFFE5E5);
  static const cardShadow = Color(0x0D000000);
  static const shadowBlue = Color(0x405B8CFF);

  static const gradientBlue = LinearGradient(
    colors: [Color(0xFF5B8CFF), Color(0xFF2F5BFF)],
  );
}
