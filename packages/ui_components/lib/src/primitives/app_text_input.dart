import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_borders.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class AppTextInput extends StatelessWidget {
  const AppTextInput({
    required this.controller,
    super.key,
    this.hintText,
    this.onChanged,
    this.focusNode,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.onSubmitted,
    this.readOnly = false,
    this.enabled = true,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final ValueChanged<String>? onSubmitted;
  final bool readOnly;
  final bool enabled;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      focusNode: focusNode,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText,
      onSubmitted: onSubmitted,
      readOnly: readOnly,
      enabled: enabled,
      maxLines: maxLines,
      style: AppTypography.body.copyWith(color: AppColors.textPrimary),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTypography.body.copyWith(
          color: AppColors.textSecondary.withOpacity(0.9),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.mdPlus,
          vertical: AppSpacing.md,
        ),
        filled: true,
        fillColor:
            enabled ? AppColors.surface : AppColors.background.withOpacity(0.9),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(
            color: AppColors.primary.withOpacity(0.14),
            width: AppBorders.inputWidth,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: const BorderSide(
            color: AppColors.accent,
            width: AppBorders.inputFocusedWidth,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(
            color: AppColors.primary.withOpacity(0.08),
            width: AppBorders.inputWidth,
          ),
        ),
      ),
    );
  }
}
