import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';

enum AppNotificationBadgeType { number, dot }
enum AppNotificationBadgeStyle { primary, notification }

class AppNotificationBadge extends StatelessWidget {
  final AppNotificationBadgeType type;
  final AppNotificationBadgeStyle style;
  final int? count;

  const AppNotificationBadge({
    super.key,
    required this.type,
    required this.style,
    this.count,
  });

  Color _backgroundColor(AppColorScheme colors) {
    switch (style) {
      case AppNotificationBadgeStyle.primary:
        return colors.surfaceColors.primary;
      case AppNotificationBadgeStyle.notification:
        return colors.surfaceColors.notification;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final bgColor = _backgroundColor(colors);

    if (type == AppNotificationBadgeType.dot) {
      return Container(
        width: 5,
        height: 5,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
        ),
      );
    }

    // number badge
    return Container(
      padding: const EdgeInsets.only(left: AppSpacing.s4, right: AppSpacing.s4),
      width: 16,
      height: 14,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadius.rMax),
      ),
      alignment: Alignment.center,
      child: Text(
        '${count ?? 0}',
        style: AppTypography.label4Medium.copyWith(
          color: colors.forgroundColors.inverseStatic,
        ),
      ),
    );
  }
}