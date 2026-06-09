// core/common_widget/bottom_sheet/app_menu_list_item.dart
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum AppMenuListItemState { default_, disabled, selected }

class AppMenuListItem extends StatelessWidget {
  final String label;
  final AppMenuListItemState state;
  final VoidCallback? onTap;
  final IconData? leadingIcon;
  final String? leadingSvg;
  final String? leadingPng;
  final Color? leadingIconColor;
  final bool showTrailing;

  const AppMenuListItem({
    super.key,
    required this.label,
    this.state = AppMenuListItemState.default_,
    this.onTap,
    this.leadingIcon,
    this.leadingSvg,
    this.leadingPng,
    this.leadingIconColor,
    this.showTrailing = true,
  });

  bool get _isDisabled => state == AppMenuListItemState.disabled;
  bool get _isSelected => state == AppMenuListItemState.selected;

  Widget? _buildLeading(Color iconColor) {
    if (leadingIcon != null) {
      return Icon(
        leadingIcon,
        size: AppIconSize.icon20,
        color: iconColor,
      );
    }
    if (leadingSvg != null) {
      return SvgPicture.asset(
        leadingSvg!,
        width: AppIconSize.icon20,
        height: AppIconSize.icon20,
        placeholderBuilder: (context) => Container(
          width: AppIconSize.icon20,
          height: AppIconSize.icon20,
          color: Colors.red, // 빨간색 뜨면 SVG 로드 실패
        ),
      );
    }
    if (leadingPng != null) {
      return Image.asset(
        leadingPng!,
        width: AppIconSize.icon20,
        height: AppIconSize.icon20,
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final iconColor = leadingIconColor ?? colors.forgroundColors.primary;
    final leading = _buildLeading(iconColor);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _isDisabled ? null : onTap,
      child: Opacity(
        opacity: _isDisabled ? 0.4 : 1.0,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.s20),
          child: Row(
            children: [
              if (leading != null) ...[
                leading,
                SizedBox(width: AppSpacing.s12),
              ],
              Expanded(
                child: Text(
                  label,
                  style: AppTypography.label1Medium.copyWith(
                    color: colors.forgroundColors.neutral,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.s12),
              if (_isSelected)
                Icon(
                  FluentIcons.checkmark_24_regular,
                  size: AppIconSize.icon20,
                  color: colors.forgroundColors.primary,
                ),
              if (showTrailing) ...[
                SizedBox(width: AppSpacing.s12),
                Icon(
                  FluentIcons.chevron_right_24_regular,
                  size: AppIconSize.icon20,
                  color: colors.forgroundColors.neutralSubtlest,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}