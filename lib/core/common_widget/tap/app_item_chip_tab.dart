// core/common_widget/tab/app_item_chip_tab.dart
import 'package:flutter/material.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';

enum AppItemChipTabState { default_, disabled, selected }

class AppItemChipTab extends StatelessWidget {
  final String label;
  final int? count;
  final AppItemChipTabState state;
  final VoidCallback? onPressed;

  const AppItemChipTab({
    super.key,
    required this.label,
    this.count,
    this.state = AppItemChipTabState.default_,
    this.onPressed,
  });

  bool get _isDisabled => state == AppItemChipTabState.disabled;
  bool get _isSelected => state == AppItemChipTabState.selected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    final backgroundColor = _isSelected
        ? colors.chipColors.choiceFillSelected
        : colors.chipColors.choiceFillNormal;

    final labelColor = _isSelected
        ? colors.forgroundColors.inverseStatic
        : _isDisabled
        ? colors.forgroundColors.neutralSubtle
        : colors.forgroundColors.neutralSubtle;

    final countColor = _isSelected
        ? colors.forgroundColors.primary
        : _isDisabled
        ? colors.forgroundColors.primary
        : colors.forgroundColors.inverseStatic;

    final borderColor = _isSelected
        ? Colors.transparent
        : _isDisabled
        ? colors.borderColors.neutral
        : colors.borderColors.neutral;

    return GestureDetector(
      onTap: _isDisabled ? null : onPressed,
      child: Opacity(
        opacity: _isDisabled ? 0.4 : 1.0,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          height: 32,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(AppRadius.rMax),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: AppTypography.label2Medium.copyWith(color: labelColor),
              ),
              if (count != null) ...[
                SizedBox(width: AppSpacing.s4),
                Text(
                  '$count',
                  style: AppTypography.label2Medium.copyWith(color: countColor),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}