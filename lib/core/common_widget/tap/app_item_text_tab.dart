// core/common_widget/tab/app_item_text_tab.dart
import 'package:cash_log_app/core/common_widget/badge/app_notification_badge.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

enum AppItemTextTabState { default_, disabled, selected }

class AppItemTextTab extends StatelessWidget {
  final String label;
  final AppItemTextTabState state;
  final bool hasBadge;
  final VoidCallback? onTap;

  const AppItemTextTab({
    super.key,
    required this.label,
    this.state = AppItemTextTabState.default_,
    this.hasBadge = true,
    this.onTap,
  });

  bool get _isDisabled => state == AppItemTextTabState.disabled;
  bool get _isSelected => state == AppItemTextTabState.selected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return GestureDetector(
      onTap: _isDisabled ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Opacity(
        opacity: _isDisabled ? 0.4 : 1.0,
        child: Row(
          // crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: AppTypography.h2.copyWith(
                color: _isSelected
                    ? colors.forgroundColors.neutral
                    : colors.forgroundColors.neutralSubtlest,
              ),
            ),
            if (hasBadge) ...[
              const SizedBox(width: AppSpacing.s2),
              Column(
                children: [
                  const SizedBox(height: 14,),
                  const AppNotificationBadge(
                    type: AppNotificationBadgeType.dot,
                    style: AppNotificationBadgeStyle.notification,
                  ),
                ],
              )
            ],
          ],
        ),
      ),
    );
  }
}