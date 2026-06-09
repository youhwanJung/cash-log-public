import 'package:cash_log_app/core/common_widget/tap/app_item_text_tab.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum AppBarType { empty, mainLogo, mainTitle, textTab, subIcon, subText }

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final AppBarType type;
  final VoidCallback? onLogoTap;
  final Widget? titleWidget;
  final Widget? leadingWidget;
  final VoidCallback? onLeadingTap;
  final VoidCallback? onTitleTap;
  final Widget? centerWidget;
  final VoidCallback? onCenterTap;
  final List<Widget>? trailingWidgets;
  final List<VoidCallback?>? onTrailingTaps;
  final Widget? trailingWidget;
  final VoidCallback? onTrailingTap;
  final List<String>? tabLabels;
  final int? selectedTabIndex;
  final ValueChanged<int>? onTabChanged;
  final Color? backgroundColor;
  final List<bool>? tabBadges;

  const CommonAppBar({
    super.key,
    required this.type,
    this.onLogoTap,
    this.titleWidget,
    this.leadingWidget,
    this.onLeadingTap,
    this.onTitleTap,
    this.centerWidget,
    this.onCenterTap,
    this.trailingWidgets,
    this.onTrailingTaps,
    this.trailingWidget,
    this.onTrailingTap,
    this.tabLabels,
    this.selectedTabIndex,
    this.onTabChanged,
    this.backgroundColor,
    this.tabBadges,
  });

  @override
  Size get preferredSize => const Size.fromHeight(48);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final bgColor = backgroundColor ?? colors.backgroundColors.normal;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: ColoredBox(
        color: bgColor,
        child: switch (type) {
          AppBarType.empty     => _empty(colors, bgColor),
          AppBarType.mainLogo  => _mainLogo(colors, bgColor),
          AppBarType.mainTitle => _mainTitle(colors, bgColor),
          AppBarType.textTab   => _textTab(colors, bgColor),
          AppBarType.subIcon   => _subIcon(colors, bgColor),
          AppBarType.subText   => _subText(colors, bgColor),
        },
      ),
    );
  }

  // ───────── base container ─────────
  Widget _base({
    required AppColorScheme colors,
    required Color bgColor,
    Widget? leading,
    Widget? center,
    Widget? trailing,
    double leftPadding = AppSpacing.s12 + AppSpacing.s8,
    double rightPadding = AppSpacing.s12,
  }) {
    return SafeArea(
      bottom: false,
      child: Container(
        height: 48,
        color: bgColor,
        padding: EdgeInsets.only(
          left: leftPadding,
          right: rightPadding,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (center != null) Center(child: center),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (leading != null) leading else const SizedBox(),
                if (trailing != null) trailing else const SizedBox(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _empty(AppColorScheme colors, Color bgColor) {
    return _base(colors: colors, bgColor: bgColor);
  }

  Widget _mainLogo(AppColorScheme colors, Color bgColor) {
    return _base(
      colors: colors,
      bgColor: bgColor,
      leading: GestureDetector(
        onTap: onLogoTap,
        child: SvgPicture.asset('assets/svg/Logo.svg', width: 57, height: 22),
      ),
      trailing: _buildTrailingWidgets(),
      leftPadding: AppSpacing.s12 + AppSpacing.s8,
      rightPadding: AppSpacing.s12,
    );
  }

  Widget _mainTitle(AppColorScheme colors, Color bgColor) {
    return _base(
      colors: colors,
      bgColor: bgColor,
      leading: GestureDetector(
        onTap: onTitleTap,
        child: titleWidget,
      ),
      trailing: _buildTrailingWidgets(),
      leftPadding: AppSpacing.s12 + AppSpacing.s8,
      rightPadding: AppSpacing.s12,
    );
  }

  Widget _textTab(AppColorScheme colors, Color bgColor) {
    return _base(
      colors: colors,
      bgColor: bgColor,
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(tabLabels?.length ?? 0, (index) {
          final isSelected = index == (selectedTabIndex ?? 0);
          return Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 0 : AppSpacing.s8,  // 첫번째만 왼쪽 패딩 0
              right: AppSpacing.s8,
            ),
            child: AppItemTextTab(
              label: tabLabels![index],
              hasBadge: tabBadges?[index] ?? false,
              state: isSelected
                  ? AppItemTextTabState.selected
                  : AppItemTextTabState.default_,
              onTap: () => onTabChanged?.call(index),
            ),
          );
        }),
      ),
      trailing: _buildTrailingWidgets(),
      leftPadding: AppSpacing.s12 + AppSpacing.s8,
      rightPadding: AppSpacing.s12,
    );
  }

  Widget _subIcon(AppColorScheme colors, Color bgColor) {
    return _base(
      colors: colors,
      bgColor: bgColor,
      leading: GestureDetector(
        onTap: onLeadingTap,
        child: leadingWidget,
      ),
      center: GestureDetector(
        onTap: onCenterTap,
        child: centerWidget,
      ),
      trailing: _buildTrailingWidgets(),
      leftPadding: AppSpacing.s12,
      rightPadding: AppSpacing.s12,
    );
  }

  Widget _subText(AppColorScheme colors, Color bgColor) {
    return _base(
      colors: colors,
      bgColor: bgColor,
      leading: GestureDetector(
        onTap: onLeadingTap,
        child: leadingWidget,
      ),
      center: GestureDetector(
        onTap: onCenterTap,
        child: centerWidget,
      ),
      trailing: GestureDetector(
        onTap: onTrailingTap,
        child: trailingWidget,
      ),
      leftPadding: AppSpacing.s12,
      rightPadding: AppSpacing.s12 + AppSpacing.s8,
    );
  }

  // ───────── trailing widgets ─────────
  Widget? _buildTrailingWidgets() {
    if (trailingWidgets == null || trailingWidgets!.isEmpty) return null;
    final List<Widget> result = [];
    for (int i = 0; i < trailingWidgets!.length; i++) {
      if (i != 0) result.add(const SizedBox(width: AppSpacing.s6));
      result.add(trailingWidgets![i]);
    }
    return Row(mainAxisSize: MainAxisSize.min, children: result);
  }
}