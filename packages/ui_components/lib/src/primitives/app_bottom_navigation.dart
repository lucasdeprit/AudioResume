import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_elevation.dart';
import '../theme/app_radius.dart';
import '../theme/app_shadows.dart';
import '../theme/app_sizes.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class AppBottomNavItem {
  const AppBottomNavItem({
    required this.icon,
    required this.label,
    this.showBadge = false,
    this.badgeCount,
  }) : assert(badgeCount == null || badgeCount >= 0);

  final IconData icon;
  final String label;
  final bool showBadge;

  /// Badge behavior contract:
  /// - showBadge == false => no badge (badgeCount ignored)
  /// - showBadge == true && badgeCount == null => dot badge
  /// - showBadge == true && badgeCount == 0 => hidden badge
  /// - showBadge == true && badgeCount > 0 => numeric badge (capped at 99+)
  final int? badgeCount;
}

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    required this.items,
    required this.selectedIndex,
    required this.onItemTap,
    super.key,
    this.showCenterAction = false,
    this.onCenterActionTap,
    this.centerActionIcon = Icons.add,
  })  : assert(items.length >= 2),
        assert(selectedIndex >= 0),
        assert(selectedIndex < items.length);

  final List<AppBottomNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onItemTap;
  final bool showCenterAction;
  final VoidCallback? onCenterActionTap;
  final IconData centerActionIcon;

  @override
  Widget build(BuildContext context) {
    final int leftCenterIndex = (items.length ~/ 2) - 1;

    final navBar = Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        0,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.xxl),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: AppColors.info.withOpacity(
                AppShadows.bottomNavigationOpacity,
              ),
              blurRadius: 28,
              spreadRadius: 2,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.sm,
          AppSpacing.sm,
          AppSpacing.sm,
          0,
        ),
        child: SafeArea(
          top: false,
          minimum: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
          child: Row(
            children: () {
              final children = <Widget>[];

              for (var index = 0; index < items.length; index++) {
                final item = items[index];
                final isSelected = index == selectedIndex;
                final color =
                    isSelected ? AppColors.info : AppColors.textSecondary;

                children.add(
                  Expanded(
                    child: Semantics(
                      button: true,
                      selected: isSelected,
                      label: item.label,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                        onTap: () => onItemTap(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          curve: Curves.easeOut,
                          margin: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xxs,
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.xs,
                            horizontal: AppSpacing.xs,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.info.withOpacity(0.08)
                                : AppColors.transparent,
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _NavIcon(item: item, color: color),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                item.label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.caption.copyWith(
                                  color: color,
                                  fontSize: isSelected ? 12 : 11,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );

                if (showCenterAction && index == leftCenterIndex) {
                  children.add(
                    const SizedBox(width: AppSpacing.xxl + AppSpacing.md),
                  );
                }
              }

              return children;
            }(),
          ),
        ),
      ),
    );

    if (!showCenterAction) {
      return navBar;
    }

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xxl),
          child: navBar,
        ),
        SizedBox(
          width: AppRadius.fab + AppSpacing.md,
          height: AppRadius.fab + AppSpacing.md,
          child: Tooltip(
            message: 'Center action',
            child: Semantics(
              button: true,
              label: 'Center action',
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: AppColors.info.withOpacity(0.14),
                      blurRadius: 22,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(AppSpacing.xs),
                child: Material(
                  shape: const CircleBorder(),
                  elevation: AppElevation.centerAction,
                  child: Ink(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: <Color>[AppColors.info, AppColors.primary],
                      ),
                    ),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: onCenterActionTap,
                      child: Icon(centerActionIcon, color: AppColors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _NavIcon extends StatelessWidget {
  const _NavIcon({required this.item, required this.color});

  final AppBottomNavItem item;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final shouldShowBadge =
        item.showBadge && (item.badgeCount == null || item.badgeCount! > 0);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(item.icon, color: color, size: AppSizes.bottomNavigationIcon),
        if (shouldShowBadge)
          Positioned(
            top: -AppSpacing.xs,
            right: -AppSpacing.sm,
            child: _Badge(count: item.badgeCount),
          ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({this.count});

  final int? count;

  @override
  Widget build(BuildContext context) {
    final label = count != null ? _formatCount(count!) : null;
    final isDot = label == null;

    return Container(
      constraints: BoxConstraints(
        minWidth: isDot ? AppSpacing.sm : AppSpacing.lg,
        minHeight: isDot ? AppSpacing.sm : AppSpacing.lg,
      ),
      padding: isDot
          ? EdgeInsets.zero
          : const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      decoration: BoxDecoration(
        color: AppColors.accent2,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      alignment: Alignment.center,
      child: isDot
          ? null
          : Text(
              label,
              style: AppTypography.caption.copyWith(
                color: AppColors.white,
                fontSize: AppSizes.badgeCountFontSize,
                height: 1,
                fontWeight: FontWeight.w600,
              ),
            ),
    );
  }

  String _formatCount(int count) {
    if (count > 99) return '99+';
    if (count < 0) return '0';
    return '$count';
  }
}
