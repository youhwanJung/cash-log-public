// core/common_widget/progress/app_progress_step.dart
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

enum AppProgressStepState { active, complete }

class AppProgressStep extends StatelessWidget {
  final String label;
  final double progress; // 0.0 ~ 1.0
  final AppProgressStepState state;

  const AppProgressStep({
    super.key,
    required this.label,
    required this.progress,
    this.state = AppProgressStepState.active,
  });

  bool get _isComplete => state == AppProgressStepState.complete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Row(
      children: [
        Text(
          label,
          style: AppTypography.b3Medium.copyWith(
            color: _isComplete
                ? colors.forgroundColors.neutralSubtlest
                : colors.forgroundColors.primary,
          ),
        ),
        const SizedBox(width: AppSpacing.s12),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.rMax),
            child: Stack(
              children: [
                // 배경
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: _isComplete
                        ? colors.surfaceColors.primary.withValues(alpha: 0.2)
                        : colors.surfaceColors.neutralSubtler,
                    borderRadius: BorderRadius.circular(AppRadius.rMax),
                  ),
                ),
                // 진행바
                if (!_isComplete)
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final minWidth = 8.0;
                      final calculatedWidth = constraints.maxWidth * progress.clamp(0.0, 1.0);
                      final width = calculatedWidth < minWidth ? minWidth : calculatedWidth;

                      return Container(
                        width: width,
                        height: 8,
                        decoration: BoxDecoration(
                          color: colors.forgroundColors.primary,
                          borderRadius: BorderRadius.circular(AppRadius.rMax),
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}