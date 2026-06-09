// app_alert_bottom_sheet.dart

import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

class AppAlertBottomSheet extends StatelessWidget {
  final Widget icon;
  final String title;
  final String? subText;
  final String buttonLabel;
  final VoidCallback? onButtonPressed;

  const AppAlertBottomSheet({
    super.key,
    required this.icon,
    required this.title,
    this.subText,
    required this.buttonLabel,
    this.onButtonPressed,
  });

  static Future<void> show({
    required BuildContext context,
    required Widget icon,
    required String title,
    String? subText,
    required String buttonLabel,
    VoidCallback? onButtonPressed,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (_) => AppAlertBottomSheet(
        icon: icon,
        title: title,
        subText: subText,
        buttonLabel: buttonLabel,
        onButtonPressed: onButtonPressed,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Container(
      decoration: BoxDecoration(
        color: colors.backgroundColors.normal,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r20),
        ),
      ),
      padding: EdgeInsets.only(
        top: AppSpacing.s8,
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      child: Container(
        padding: EdgeInsets.only(
          left: AppSpacing.s20,
          right: AppSpacing.s20,
          top: AppSpacing.s12,
          bottom: AppSpacing.s12,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: AppSpacing.s24,),
            icon,
            SizedBox(height: AppSpacing.s10),
            Text(
              title,
              style: AppTypography.h2.copyWith(
                color: colors.forgroundColors.neutral,
              ),
            ),
            if (subText != null) ...[
              SizedBox(height: AppSpacing.s8),
              Text(
                subText!,
                style: AppTypography.b2Regular.copyWith(
                  color: colors.forgroundColors.neutralSubtler,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            SizedBox(height: AppSpacing.s24),
            AppButton(
              onPressed: onButtonPressed,
              type: AppButtonType.primary,
              size: ButtonSize.xl,
              isFullWidth: true,
              label: buttonLabel,
            ),
          ],
        ),
      )
    );
  }
}