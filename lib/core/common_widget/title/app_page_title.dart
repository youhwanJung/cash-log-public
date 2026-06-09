import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

class AppPageTitle extends StatelessWidget {
  final Widget title;
  final String? subTitle;
  final String? subText;

  const AppPageTitle({
    super.key,
    required this.title,
    this.subTitle,
    this.subText,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (subTitle != null) ...[
          Text(
            subTitle!,
            style: AppTypography.b2Medium.copyWith(
              color: colors.forgroundColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.s8),
        ],
        title,
        if (subText != null) ...[
          const SizedBox(height: AppSpacing.s8),
          Text(
            subText!,
            style: AppTypography.b2Regular.copyWith(
              color: colors.forgroundColors.neutralSubtler,
            ),
          ),
        ],
      ],
    );
  }
}