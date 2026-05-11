import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  static ThemeData light() {
    const colorScheme = ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.white,
      secondary: AppColors.accent,
      onSecondary: AppColors.white,
      error: AppColors.accent2,
      onError: AppColors.white,
      surface: AppColors.surface,
      onSurface: AppColors.primary,
    );

    return ThemeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      textTheme: AppTypography.lightTextTheme(),
      extensions: const <ThemeExtension<dynamic>>[
        AppSemanticColors.light,
      ],
      useMaterial3: true,
    );
  }
}
