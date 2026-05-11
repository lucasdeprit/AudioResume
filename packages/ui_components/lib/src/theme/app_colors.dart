import 'package:flutter/material.dart';

/// Core design tokens for app colors.
///
/// Token source: `docs/design/ChatGPTImage.png` (design artifact).
///
/// Rationale: keep token names semantic for light theme usage while preserving
/// inverse/dark-like values explicitly (for overlays and future dark surfaces).
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF0D1117);
  static const Color textPrimary = Color(0xFF0D1117);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceInverse = Color(0xFF1A1F2B);
  static const Color textSecondary = Color(0xFF4B5563);
  static const Color background = Color(0xFFF1F3F5);

  static const Color accent = Color(0xFFFF8A00);
  static const Color accent2 = Color(0xFFFF4D6D);
  static const Color success = Color(0xFF22C55E);
  static const Color info = Color(0xFF3B82F6);

  static const Color white = Color(0xFFFFFFFF);
  static const Color transparent = Color(0x00000000);
}

/// Semantic, non-Material color roles used across features.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.success,
    required this.info,
    required this.accentAlt,
  });

  final Color success;
  final Color info;
  final Color accentAlt;

  static const AppSemanticColors light = AppSemanticColors(
    success: AppColors.success,
    info: AppColors.info,
    accentAlt: AppColors.accent2,
  );

  @override
  AppSemanticColors copyWith({Color? success, Color? info, Color? accentAlt}) {
    return AppSemanticColors(
      success: success ?? this.success,
      info: info ?? this.info,
      accentAlt: accentAlt ?? this.accentAlt,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      success: Color.lerp(success, other.success, t) ?? success,
      info: Color.lerp(info, other.info, t) ?? info,
      accentAlt: Color.lerp(accentAlt, other.accentAlt, t) ?? accentAlt,
    );
  }
}
