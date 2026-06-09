import 'package:cash_log_app/core/common_widget/bottom_sheet/app_bottom_sheet_navigation.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:flutter/material.dart';

class AppCustomFlexibleBottomSheet extends StatelessWidget {
  final String? title;
  final String buttonLabel;
  final Widget child;
  final VoidCallback? onPressed;
  final Listenable? listenable;
  final bool Function()? isEnabled;

  const AppCustomFlexibleBottomSheet({
    super.key,
    this.title,
    required this.buttonLabel,
    required this.child,
    this.onPressed,
    this.listenable,
    this.isEnabled,
  });

  static Future<void> show({
    required BuildContext context,
    String? title,
    required String buttonLabel,
    required Widget child,
    VoidCallback? onPressed,
    Listenable? listenable,
    bool Function()? isEnabled,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: AppCustomFlexibleBottomSheet(
          title: title,
          buttonLabel: buttonLabel,
          onPressed: onPressed,
          listenable: listenable,
          isEnabled: isEnabled,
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
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: AppSpacing.s8),
          if (title != null) ...[
            AppBottomSheetNavigation(
              title: title!,
              onClose: () => Navigator.pop(context),
            ),
          ],
          // ── Custom Area ──
          Flexible(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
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
            child: listenable != null
                ? ListenableBuilder(
              listenable: listenable!,
              builder: (context, _) => AppButton(
                onPressed: (isEnabled?.call() ?? true)
                    ? (onPressed ?? () => Navigator.pop(context))
                    : null,
                type: AppButtonType.primary,
                size: ButtonSize.xl,
                isFullWidth: true,
                label: buttonLabel,
              ),
            )
                : AppButton(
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