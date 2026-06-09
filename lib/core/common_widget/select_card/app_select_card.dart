// app_select_card.dart

import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

enum AppSelectCardType { defaultType, disabled }

class AppSelectCard extends StatefulWidget {
  final String label;
  final String? subText;
  final IconData? leadingIcon;
  final bool isSelected;
  final bool showCheckMark;
  final VoidCallback? onPressed;
  final AppSelectCardType type;

  const AppSelectCard({
    super.key,
    required this.label,
    this.subText,
    this.leadingIcon,
    this.isSelected = false,
    this.showCheckMark = true,
    this.onPressed,
    this.type = AppSelectCardType.defaultType,
  });

  @override
  State<AppSelectCard> createState() => _AppSelectCardState();
}

class _AppSelectCardState extends State<AppSelectCard> {
  bool _isPressed = false;

  bool get _isDisabled => widget.type == AppSelectCardType.disabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Listener(
      onPointerDown: (_) {
        if (_isDisabled) return;
        setState(() => _isPressed = true);
      },
      onPointerUp: (_) {
        if (_isDisabled) return;
        setState(() => _isPressed = false);
        widget.onPressed?.call();
      },
      onPointerCancel: (_) => setState(() => _isPressed = false),
      child: Opacity(
        opacity: _isDisabled ? 0.4 : 1.0,
        child: Stack(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              padding: EdgeInsets.all(AppSpacing.s16),
              decoration: BoxDecoration(
                color: colors.surfaceColors.subtle,
                borderRadius: BorderRadius.circular(AppRadius.r10),
                border: Border.all(
                  color: widget.isSelected
                      ? colors.borderColors.primary
                      : colors.borderColors.neutral,
                  width: 1,
                ),
                boxShadow: widget.isSelected
                    ? [
                  BoxShadow(
                    color: colors.shadowColors.primary.withValues(alpha: 0.08),
                    offset: const Offset(0, 10),
                    blurRadius: 20,
                    spreadRadius: 0,
                  ),
                ]
                    : null,
              ),
              child: Row(
                children: [
                  if (widget.leadingIcon != null) ...[
                    Icon(
                      widget.leadingIcon,
                      size: AppIconSize.icon20,
                      color: widget.isSelected
                          ? colors.forgroundColors.primary
                          : colors.forgroundColors.neutralSubtle,
                    ),
                    const SizedBox(width: AppSpacing.s12),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.label,
                          style: AppTypography.label1Medium.copyWith(
                            color: widget.isSelected
                                ? colors.forgroundColors.primary
                                : colors.forgroundColors.neutral,
                          ),
                        ),
                        if (widget.subText != null) ...[
                          const SizedBox(height: AppSpacing.s2),
                          Text(
                            widget.subText!,
                            style: AppTypography.c2Regular.copyWith(
                              color: colors.forgroundColors.neutralSubtler,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (widget.showCheckMark) ...[
                    const SizedBox(width: AppSpacing.s8),
                    Icon(
                      FluentIcons.checkmark_24_regular,
                      size: AppIconSize.icon20,
                      color: widget.isSelected
                          ? colors.forgroundColors.primary
                          : Colors.transparent,
                    ),
                  ],
                ],
              ),
            ),
            Positioned.fill(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.r10),
                  color: _isPressed
                      ? widget.isSelected
                      ? colors.interactionlayerColors.indigo.withValues(alpha: 0.04)
                      : colors.interactionlayerColors.dark.withValues(alpha: 0.04)
                      : Colors.transparent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}