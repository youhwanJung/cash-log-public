import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

enum AppChipVariant { choice, input }
enum AppChipType { defaultType, disabled, selected }

class AppChip extends StatefulWidget {
  final AppChipVariant variant;
  final AppChipType type;
  final String label;
  final Color? dotColor;
  final bool showDotBorder;
  final int? count;
  final VoidCallback? onPressed;
  final VoidCallback? onDelete;

  const AppChip({
    super.key,
    this.variant = AppChipVariant.choice,
    this.type = AppChipType.defaultType,
    required this.label,
    this.dotColor,
    this.showDotBorder = false,
    this.count,
    this.onPressed,
    this.onDelete,
  });

  @override
  State<AppChip> createState() => _AppChipState();
}

class _AppChipState extends State<AppChip> {
  bool _isPressed = false;

  bool get _isDisabled => widget.type == AppChipType.disabled;
  bool get _isSelected => widget.type == AppChipType.selected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return GestureDetector(
      onTap: _isDisabled ? null : widget.onPressed,
      onTapDown: _isDisabled ? null : (_) => setState(() => _isPressed = true),
      onTapUp: _isDisabled ? null : (_) => setState(() => _isPressed = false),
      onTapCancel: _isDisabled ? null : () => setState(() => _isPressed = false),
      child: Opacity(
        opacity: _isDisabled ? 0.4 : 1.0,
        child: Stack(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s12,
                vertical: AppSpacing.s6,
              ),
              decoration: BoxDecoration(
                color: _resolvedBackgroundColor(colors),
                borderRadius: BorderRadius.circular(AppRadius.rMax),
                border: Border.all(
                  color: _resolvedBorderColor(colors),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // dot (choice chip)
                  if (widget.variant == AppChipVariant.choice && widget.dotColor != null) ...[
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isDisabled
                            ? widget.dotColor!.withValues(alpha: 0.4)
                            : widget.dotColor,
                        border: widget.showDotBorder
                            ? Border.all(
                          color: _isDisabled
                              ? colors.borderColors.neutral.withValues(alpha: 0.4)
                              : colors.borderColors.neutral,
                          width: 1.5,
                        )
                            : null,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s4),
                  ],
                  // label
                  Text(
                    widget.label,
                    style: AppTypography.label2Medium.copyWith(
                      color: _resolvedTextColor(colors),
                    ),
                  ),
                  // count (choice chip)
                  if (widget.variant == AppChipVariant.choice && widget.count != null) ...[
                    const SizedBox(width: AppSpacing.s4),
                    Text(
                      '${widget.count}',
                      style: AppTypography.label2Medium.copyWith(
                        color: _isSelected
                            ? colors.forgroundColors.inverseStatic.withValues(alpha: 0.6)
                            : colors.forgroundColors.primary,
                      ),
                    ),
                  ],
                  // delete (input chip)
                  if (widget.variant == AppChipVariant.input) ...[
                    const SizedBox(width: AppSpacing.s4),
                    GestureDetector(
                      onTap: _isDisabled ? null : widget.onDelete,
                      child: Icon(
                        Icons.close,
                        size: 14,
                        color: _resolvedTextColor(colors),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            // pressed overlay
            if (_isPressed)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: colors.interactionlayerColors.dark.withValues(alpha: 0.04),
                    borderRadius: BorderRadius.circular(AppRadius.rMax),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _resolvedBackgroundColor(AppColorScheme colors) {
    if (_isSelected) return colors.chipColors.choiceFillSelected;
    return colors.chipColors.choiceFillNormal;
  }

  Color _resolvedBorderColor(AppColorScheme colors) {
    if (_isSelected) return Colors.transparent;
    return colors.borderColors.neutral;
  }

  Color _resolvedTextColor(AppColorScheme colors) {
    if (_isSelected) return colors.forgroundColors.inverseStatic;
    return colors.forgroundColors.neutralSubtle;
  }
}