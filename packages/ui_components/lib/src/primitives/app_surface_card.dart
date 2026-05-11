import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_shadows.dart';

class AppSurfaceCard extends StatelessWidget {
  const AppSurfaceCard({
    required this.child,
    super.key,
    this.padding,
    this.backgroundColor = AppColors.surface,
    this.borderRadius = AppRadius.lg,
    this.boxShadow,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color backgroundColor;
  final double borderRadius;
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: boxShadow ??
            const <BoxShadow>[
              BoxShadow(
                color: Color(0x120F1B3D),
                blurRadius: AppShadows.cardBlur,
                offset: AppShadows.cardOffset,
              ),
            ],
      ),
      child: child,
    );
  }
}
