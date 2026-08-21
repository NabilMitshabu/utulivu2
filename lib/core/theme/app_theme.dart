import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Polices de l'application.
///
/// Montserrat est déclarée dans `pubspec.yaml` et appliquée globalement
/// via [AppTheme] : tout `Text` sans `fontFamily` explicite l'hérite.
sealed class AppFonts {
  static const String family = 'Montserrat';
}

sealed class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    fontFamily: AppFonts.family,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
  );
}
