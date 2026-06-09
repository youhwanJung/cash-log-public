// app_rule_item.dart
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

class AppRuleItem extends StatelessWidget {
  final String label;
  final bool isValid;

  const AppRuleItem({
    super.key,
    required this.label,
    required this.isValid,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    final iconColor = isValid
        ? colors.forgroundColors.primary
        : colors.forgroundColors.neutralSubtlest;

    final textColor = isValid
        ? colors.forgroundColors.neutralSubtle
        : colors.forgroundColors.neutralSubtlest;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          FluentIcons.checkmark_24_filled,
          size: AppIconSize.icon14,
          color: iconColor,
        ),
        SizedBox(width: AppSpacing.s2),
        Text(
          label,
          style: AppTypography.c2Regular.copyWith(color: textColor),
        ),
      ],
    );
  }
}