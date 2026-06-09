import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

enum BottomSheetNavigationType { default_, depth }

class AppBottomSheetNavigation extends StatelessWidget {
  final String title;
  final BottomSheetNavigationType type;
  final VoidCallback onClose;
  final VoidCallback? onPrev;

  const AppBottomSheetNavigation({
    super.key,
    required this.title,
    required this.onClose,
    this.type = BottomSheetNavigationType.default_,
    this.onPrev,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.s12),
      child: Row(
        children: [
          if (type == BottomSheetNavigationType.depth)
            AppGhostIcon(
              onPressed: onPrev,
              type: AppGhostIconType.secondary,
              size: AppGhostIconSize.lg,
              isLoading: false,
              icon: FluentIcons.chevron_left_24_regular,
            ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: type == BottomSheetNavigationType.default_ ? AppSpacing.s4 : 0,
              ),
              child: Text(
                title,
                textAlign: type == BottomSheetNavigationType.depth
                    ? TextAlign.center
                    : TextAlign.start,
                style: AppTypography.h4.copyWith(
                  color: colors.forgroundColors.neutral,
                ),
              ),
            ),
          ),
          AppGhostIcon(
            onPressed: onClose,
            type: AppGhostIconType.secondary,
            size: AppGhostIconSize.lg,
            isLoading: false,
            icon: FluentIcons.dismiss_24_regular,
          ),
        ],
      ),
    );
  }
}