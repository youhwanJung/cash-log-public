// core/common_widget/title/app_section_title.dart
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

enum AppSectionTitleType { section, list }

class AppSectionTitle extends StatelessWidget {
  final AppSectionTitleType type;
  final String title;
  final int? count;
  final String? trailingLabel;
  final VoidCallback? onTrailingTap;
  final Widget? trailingWidget;

  const AppSectionTitle({
    super.key,
    this.type = AppSectionTitleType.section,
    required this.title,
    this.count,
    this.trailingLabel,
    this.onTrailingTap,
    this.trailingWidget,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Row(
      children: [
        Text(
          title,
          style: type == AppSectionTitleType.section
              ? AppTypography.h4Bold.copyWith(color: colors.forgroundColors.neutral)
              : AppTypography.b2Medium.copyWith(color: colors.forgroundColors.neutralSubtle),
        ),
        if (count != null) ...[
          const SizedBox(width: AppSpacing.s4),
          Text(
            '$count',
            style: type == AppSectionTitleType.section
                ? AppTypography.h4Bold.copyWith(color: colors.forgroundColors.primary)
                : AppTypography.b2Medium.copyWith(color: colors.forgroundColors.primary),
          ),
        ],
        const Spacer(),
        if (trailingWidget != null)
          trailingWidget!
        else if (trailingLabel != null)
          GestureDetector(
            onTap: onTrailingTap,
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  trailingLabel!,
                  style: AppTypography.label2Regular.copyWith(
                    color: colors.forgroundColors.neutralSubtler,
                  ),
                ),
                if (type == AppSectionTitleType.list) ...[
                  const SizedBox(width: AppSpacing.s4),
                  Icon(
                    Icons.arrow_drop_down,
                    size: 20,
                    color: colors.forgroundColors.neutralSubtler,
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}