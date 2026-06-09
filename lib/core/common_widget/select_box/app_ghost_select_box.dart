// app_ghost_select_box.dart

import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

enum AppGhostSelectBoxType { defaultType, disabled }

class AppGhostSelectBox extends StatelessWidget {
  final String label;
  final bool isOpen;
  final VoidCallback? onPressed;
  final AppGhostSelectBoxType type;

  const AppGhostSelectBox({
    super.key,
    required this.label,
    this.isOpen = false,
    this.onPressed,
    this.type = AppGhostSelectBoxType.defaultType,
  });

  bool get _isDisabled => type == AppGhostSelectBoxType.disabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return GestureDetector(
      onTap: _isDisabled ? null : onPressed,
      behavior: HitTestBehavior.opaque,
      child: Opacity(
        opacity: _isDisabled ? 0.4 : 1.0,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: AppTypography.b2Medium.copyWith(
                color: colors.forgroundColors.neutralSubtler,
              ),
            ),
            const SizedBox(width: AppSpacing.s2),
            Icon(
              isOpen
                  ? FluentIcons.caret_up_24_filled
                  : FluentIcons.caret_down_24_filled,
              size: AppIconSize.icon12,
              color: colors.forgroundColors.neutralSubtler,
            ),
          ],
        ),
      ),
    );
  }
}