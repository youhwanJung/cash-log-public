// app_list_item.dart

import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

enum AppListItemType { defaultType, disabled }
enum AppListItemDepth { none, depth }

class AppListItem extends StatelessWidget {
  final String label;
  final List<String>? subTexts;
  final Widget? leadingWidget;
  final String? trailingLabel;
  final String? trailingSubText;
  final Widget? trailingWidget;
  final AppListItemType type;
  final AppListItemDepth depth;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onPressed;

  const AppListItem({
    super.key,
    required this.label,
    this.subTexts,
    this.leadingWidget,
    this.trailingLabel,
    this.trailingSubText,
    this.trailingWidget,
    this.type = AppListItemType.defaultType,
    this.depth = AppListItemDepth.none,
    this.padding,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final isDisabled = type == AppListItemType.disabled;
    final hasDepth = depth == AppListItemDepth.depth;
    final hasTrailing = trailingWidget != null || trailingLabel != null;

    return GestureDetector(
      onTap: isDisabled ? null : onPressed,
      behavior: HitTestBehavior.opaque,
      child: Opacity(
        opacity: isDisabled ? 0.4 : 1.0,
        child: Padding(
          padding: padding ?? EdgeInsets.symmetric(vertical: AppSpacing.s16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (leadingWidget != null) leadingWidget!,
                        Text(
                          label,
                          style: AppTypography.label1Medium.copyWith(
                            color: colors.forgroundColors.neutral,
                          ),
                        ),
                      ],
                    ),
                    if (subTexts != null && subTexts!.isNotEmpty) ...[
                      SizedBox(height: AppSpacing.s2),
                      Row(
                        children: subTexts!.asMap().entries.map((entry) {
                          final isLast = entry.key == subTexts!.length - 1;
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                entry.value,
                                style: AppTypography.c2Regular.copyWith(
                                  color: colors.forgroundColors.neutralSubtler,
                                ),
                              ),
                              if (!isLast) ...[
                                SizedBox(width: AppSpacing.s6),
                                AppDivider(
                                  direction: DividerDirection.vertical,
                                  type: DividerType.strong,
                                  height: 18,
                                ),
                                SizedBox(width: AppSpacing.s6),
                              ],
                            ],
                          );
                        }).toList(),
                      ),
                    ],
                  ],
                ),
              ),
              if (hasTrailing) ...[
                SizedBox(width: AppSpacing.s8),
                trailingWidget ??
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              trailingLabel!,
                              style: AppTypography.label1Medium.copyWith(
                                color: colors.forgroundColors.neutral,
                              ),
                            ),
                            if (hasDepth) ...[
                              SizedBox(width: AppSpacing.s4),
                              Icon(
                                Icons.chevron_right,
                                size: 16,
                                color: colors.forgroundColors.neutralSubtle,
                              ),
                            ],
                          ],
                        ),
                        if (trailingSubText != null) ...[
                          SizedBox(height: AppSpacing.s2),
                          Text(
                            trailingSubText!,
                            style: AppTypography.c2Regular.copyWith(
                              color: colors.forgroundColors.neutralSubtler,
                            ),
                          ),
                        ],
                      ],
                    ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}