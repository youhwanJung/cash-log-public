// app_custom_fixed_bottom_sheet.dart

import 'package:cash_log_app/core/common_widget/bottom_sheet/app_bottom_sheet_navigation.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:flutter/material.dart';

class AppCustomFixedBottomSheet extends StatelessWidget {
  final String title;
  final String buttonLabel;
  final Widget child;
  final VoidCallback? onPressed;
  final ScrollController? scrollController;

  const AppCustomFixedBottomSheet({
    super.key,
    required this.title,
    required this.buttonLabel,
    required this.child,
    this.onPressed,
    this.scrollController,
  });

  static Future<void> show({
    required BuildContext context,
    required String title,
    required String buttonLabel,
    required Widget child,
    VoidCallback? onPressed,
    ScrollController? scrollController,
    bool isDismissible = true,
    bool enableDrag = true,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      builder: (context) => SizedBox(
        height: MediaQuery.of(context).size.height,
        child: AppCustomFixedBottomSheet(
          title: title,
          buttonLabel: buttonLabel,
          onPressed: onPressed,
          scrollController: scrollController,
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Container(
      decoration: BoxDecoration(
        color: colors.backgroundColors.normal,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.r20)),
      ),
      padding: EdgeInsets.only(
        bottom: AppSpacing.s12 + MediaQuery.of(context).padding.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          SizedBox(height: AppSpacing.s8),
          AppBottomSheetNavigation(
            title: title,
            onClose: () => Navigator.pop(context),
          ),
          // ── Custom Area ──
          Expanded(
            child: SingleChildScrollView(
              controller: scrollController,
              child: Padding(
                padding: EdgeInsets.only(
                  left: AppSpacing.s20,
                  right: AppSpacing.s20,
                  top: AppSpacing.s8,
                  bottom: AppSpacing.s12,
                ),
                child: child,
              ),
            ),
          ),
          // ── 버튼 ──
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
            child: AppButton(
              onPressed: onPressed ?? () => Navigator.pop(context),
              type: AppButtonType.primary,
              size: ButtonSize.xl,
              isFullWidth: true,
              label: buttonLabel,
            ),
          ),
        ],
      ),
    );
  }
}