// core/common_widget/bottom_sheet/app_confirm_bottom_sheet.dart

import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

enum AppConfirmBottomSheetType { warning, error, confirm }

class AppConfirmBottomSheet extends StatelessWidget {
  final AppConfirmBottomSheetType type;
  final String title;
  final String message;
  final String cancelLabel;
  final String confirmLabel;
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;

  const AppConfirmBottomSheet._({
    required this.type,
    required this.title,
    required this.message,
    required this.cancelLabel,
    required this.confirmLabel,
    this.onCancel,
    this.onConfirm,
  });

  static Future<void> show({
    required BuildContext context,
    required AppConfirmBottomSheetType type,
    required String title,
    required String message,
    String cancelLabel = '취소',
    String confirmLabel = '확인',
    VoidCallback? onCancel,
    VoidCallback? onConfirm,
  }) {
    return showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      isScrollControlled: true,
      builder: (_) => AppConfirmBottomSheet._(
        type: type,
        title: title,
        message: message,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
        onCancel: onCancel,
        onConfirm: onConfirm,
      ),
    );
  }

  String get _icon {
    switch (type) {
      case AppConfirmBottomSheetType.warning:
        return 'assets/svg/fluent_warning-24-filled.svg';
      case AppConfirmBottomSheetType.error:
        return 'assets/svg/fluent_error-circle-24-filled.svg';
      case AppConfirmBottomSheetType.confirm:
        return 'assets/svg/fluent_checkmark-circle-24-filled.svg';
    }
  }

  Color _iconColor(AppColorScheme colors) {
    switch (type) {
      case AppConfirmBottomSheetType.warning:
        return colors.accentColors.orange;
      case AppConfirmBottomSheetType.error:
        return colors.accentColors.red;
      case AppConfirmBottomSheetType.confirm:
        return colors.accentColors.indigo;
    }
  }

  AppButtonType get _confirmButtonType {
    switch (type) {
      case AppConfirmBottomSheetType.warning:
        return AppButtonType.primary;
      case AppConfirmBottomSheetType.error:
        return AppButtonType.primary;
      case AppConfirmBottomSheetType.confirm:
        return AppButtonType.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceColors.normal,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.r20),
        ),
      ),
      padding: const EdgeInsets.only(
        top: AppSpacing.s8
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.only(
                left: AppSpacing.s20,
                right: AppSpacing.s20,
                top: AppSpacing.s12,
                bottom: AppSpacing.s12,
              ),
              child: Container(
                padding: EdgeInsets.only(
                  top: AppSpacing.s24,
                  bottom: AppSpacing.s24,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 아이콘
                    SvgPicture.asset(
                      _icon,
                      width: 60,
                      height: 60,
                      colorFilter: ColorFilter.mode(
                        _iconColor(colors),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s12),
                    // 제목
                    Text(
                      title,
                      style: AppTypography.h2.copyWith(
                        color: colors.forgroundColors.neutral,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.s12),
                    // 메시지
                    Text(
                      message,
                      style: AppTypography.b2Regular.copyWith(
                        color: colors.forgroundColors.neutralSubtler,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(
                left: AppSpacing.s20,
                right: AppSpacing.s20,
                top: AppSpacing.s12,
                bottom: AppSpacing.s12,
              ),
              child: Row(
                children: [
                  AppButton(
                    width: 80,
                    type: AppButtonType.tertiary,
                    size: ButtonSize.lg,
                    isFullWidth: true,
                    label: cancelLabel,
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).pop();
                      onCancel?.call();
                    },
                  ),
                  const SizedBox(width: AppSpacing.s8),
                  Expanded(
                    child: AppButton(
                      type: _confirmButtonType,
                      size: ButtonSize.lg,
                      isFullWidth: true,
                      label: confirmLabel,
                      onPressed: () {
                        Navigator.of(context, rootNavigator: true).pop();
                        onConfirm?.call();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}