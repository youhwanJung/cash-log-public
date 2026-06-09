// core/common_widget/bottom_sheet/app_menu_bottom_sheet.dart
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_bottom_sheet_navigation.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/menu_list_item/app_menu_list_item.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:flutter/material.dart';

class AppMenuBottomSheet {
  static Future<void> show({
    required BuildContext context,
    required String title,
    required List<AppMenuListItem> items,
    String? buttonLabel,
    VoidCallback? onButtonPressed,
    String? selectedItem,
    ValueChanged<String>? onItemTap,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).extension<AppColorScheme>()!.backgroundColors.normal,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _AppMenuBottomSheetContent(
        title: title,
        items: items,
        buttonLabel: buttonLabel,
        onButtonPressed: onButtonPressed,
        selectedItem: selectedItem,
        onItemTap: onItemTap,
      ),
    );
  }
}

class _AppMenuBottomSheetContent extends StatelessWidget {
  final String title;
  final List<AppMenuListItem> items;
  final String? buttonLabel;
  final VoidCallback? onButtonPressed;
  final String? selectedItem;
  final ValueChanged<String>? onItemTap;

  const _AppMenuBottomSheetContent({
    required this.title,
    required this.items,
    this.buttonLabel,
    this.onButtonPressed,
    this.selectedItem,
    this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: AppSpacing.s8),
          AppBottomSheetNavigation(
            title: title,
            onClose: () => Navigator.pop(context),
          ),
          Container(
            padding: const EdgeInsets.only(
              left: AppSpacing.s20,
              right: AppSpacing.s20,
              top: AppSpacing.s8,
              bottom: AppSpacing.s12,
            ),
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return AppMenuListItem(
                  label: item.label,
                  leadingIcon: item.leadingIcon,
                  leadingSvg: item.leadingSvg,
                  leadingPng: item.leadingPng,  // 추가
                  leadingIconColor: item.leadingIconColor,
                  showTrailing: item.showTrailing,
                  state: selectedItem == item.label
                      ? AppMenuListItemState.selected
                      : AppMenuListItemState.default_,
                  onTap: () => onItemTap?.call(item.label),
                );
              },
            ),
          ),
          if (buttonLabel != null && buttonLabel!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.s20),
              child: AppButton(
                onPressed: onButtonPressed,
                type: AppButtonType.primary,
                size: ButtonSize.xl,
                isFullWidth: true,
                label: buttonLabel!,
              ),
            ),
        ],
      ),
    );
  }
}