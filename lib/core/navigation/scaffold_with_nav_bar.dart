import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'TabReselectNotifier.dart';

class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({
    required this.navigationShell,
    super.key,
  });

  final StatefulNavigationShell navigationShell;

  // 브랜치: 홈(0), 정산(1), 친구(2)
  // UI:    홈(0), 정산(1), 지출등록(2=push), 지출(3=push), 친구(4)
  int _toBranchIndex(int uiIndex) {
    if (uiIndex == 4) return 2;
    return uiIndex;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: _buildBottomBar(context, colors),
    );
  }

  Widget _buildBottomBar(BuildContext context, AppColorScheme colors) {
    final currentBranch = navigationShell.currentIndex;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceColors.subtle,
        border: Border(
          top: BorderSide(
            color: colors.borderColors.neutral,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: _buildNavItem(
                colors: colors,
                context: context,
                icon: FluentIcons.home_24_regular,
                activeIcon: FluentIcons.home_24_filled,
                label: '홈',
                index: 0,
                isSelected: currentBranch == 0,
              ),
            ),
            Expanded(
              child: _buildNavItem(
                colors: colors,
                context: context,
                icon: FluentIcons.receipt_24_regular,
                activeIcon: FluentIcons.receipt_24_filled,
                label: '정산',
                index: 1,
                isSelected: currentBranch == 1,
              ),
            ),
            Expanded(
              child: _buildNavItem(
                colors: colors,
                context: context,
                icon: FluentIcons.barcode_scanner_24_regular,
                activeIcon: FluentIcons.barcode_scanner_24_filled,
                label: '지출 등록',
                index: 2,
                isSelected: false,
              ),
            ),
            Expanded(
              child: _buildNavItem(
                colors: colors,
                context: context,
                icon: FluentIcons.calendar_24_regular,
                activeIcon: FluentIcons.calendar_24_filled,
                label: '지출',
                index: 3,
                isSelected: false,
              ),
            ),
            Expanded(
              child: _buildNavItem(
                colors: colors,
                context: context,
                icon: FluentIcons.people_24_regular,
                activeIcon: FluentIcons.people_24_filled,
                label: '친구',
                index: 4,
                isSelected: currentBranch == 2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
    required bool isSelected,
    required AppColorScheme colors,
  }) {
    return GestureDetector(
      onTap: () => _onTap(context, index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 67,
        height: 64,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isSelected ? activeIcon : icon,
                color: isSelected
                    ? colors.forgroundColors.primary
                    : colors.forgroundColors.neutralSubtlest,
                size: AppIconSize.icon24,
              ),
              const SizedBox(height: AppSpacing.s4),
              Text(
                label,
                style: AppTypography.label4Medium.copyWith(
                  color: isSelected
                      ? colors.forgroundColors.neutral
                      : colors.forgroundColors.neutralSubtlest,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onTap(BuildContext context, int index) {
    if (index == 2) {
      context.push(AppRoutePath.EXPENSE_FROM);
      return;
    }
    if (index == 3) {
      context.push(AppRoutePath.EXPENSE);
      return;
    }

    final branchIndex = _toBranchIndex(index);

    // goBranch 먼저
    navigationShell.goBranch(branchIndex);

    // notifier는 다음 프레임에
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.mounted) {
        context.read<TabReselectNotifier>().onTabChanged(index);
      }
    });
  }
}