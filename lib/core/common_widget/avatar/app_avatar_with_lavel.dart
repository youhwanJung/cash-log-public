// app_avatar_with_label.dart

import 'package:cash_log_app/core/common_widget/avatar/app_avatar.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

enum AppAvatarWithLabelType { defaultType, disabled }

class AppAvatarWithLabel extends StatelessWidget {
  final String label;
  final String? subText;
  final String? imageUrl;
  final Widget? suffixWidget;
  final Widget? labelSuffixWidget;
  final VoidCallback? onPressed;
  final AppAvatarWithLabelType type;
  final bool isOnline;

  const AppAvatarWithLabel({
    super.key,
    required this.label,
    this.subText,
    this.imageUrl,
    this.suffixWidget,
    this.labelSuffixWidget,
    this.onPressed,
    this.type = AppAvatarWithLabelType.defaultType,
    this.isOnline = false,
  });

  bool get _isDisabled => type == AppAvatarWithLabelType.disabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return GestureDetector(
      onTap: _isDisabled ? null : onPressed,
      behavior: HitTestBehavior.opaque,
      child: Opacity(
        opacity: _isDisabled ? 0.4 : 1.0,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              AppAvatar(
                type: AppAvatarType.placeholder,
                size: AppAvatarSize.md,
                imageUrl: imageUrl,
                isOnline: isOnline,
              ),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Text(
                          label,
                          style: AppTypography.label1Medium.copyWith(
                            color: colors.forgroundColors.neutral,
                          ),
                        ),
                        if (labelSuffixWidget != null) ...[
                          const SizedBox(width: AppSpacing.s2),
                          labelSuffixWidget!,
                        ],
                      ],
                    ),
                    if (subText != null) ...[
                      const SizedBox(height: AppSpacing.s2),
                      Text(
                        subText!,
                        style: AppTypography.c2Regular.copyWith(
                          color: colors.forgroundColors.neutralSubtler,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (suffixWidget != null) ...[
                const SizedBox(width: AppSpacing.s8),
                suffixWidget!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}