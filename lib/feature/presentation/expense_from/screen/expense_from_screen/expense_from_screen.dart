import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/select_card/app_select_card.dart';
import 'package:cash_log_app/core/common_widget/title/app_page_title.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_from_screen/expense_from_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ExpenseFromScreen extends StatefulWidget {
  const ExpenseFromScreen({super.key});

  @override
  State<ExpenseFromScreen> createState() => _ExpenseFromScreenState();
}

class _ExpenseFromScreenState extends State<ExpenseFromScreen> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ExpenseFromViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
      backgroundColor: colors.backgroundColors.neutral,
      appBar: CommonAppBar(
      backgroundColor: colors.backgroundColors.neutral,
      type: AppBarType.subIcon,
      leadingWidget: AppGhostIcon(
        onPressed: () {
          context.pop();
        },
        type: AppGhostIconType.secondary,
        size: AppGhostIconSize.lg,
        isLoading: false,
        icon: FluentIcons.chevron_left_24_regular,
      ),
    ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: AppSpacing.s20,
                right: AppSpacing.s20,
                top: AppSpacing.s16,
                bottom: AppSpacing.s20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  AppPageTitle(
                    title: Text(
                      '지출 유형을\n선택해 주세요.',
                      style: AppTypography.h1.copyWith(
                        color: colors.forgroundColors.neutral,
                      ),
                    ),
                    subText: '등록하실 지출의 유형을 선택해 주세요.',
                  ),
                  SizedBox(height: AppSpacing.s28,),
                  AppSelectCard(
                    label: '개인 지출',
                    subText: '서브 텍스트',
                    isSelected: vm.selectedIndex == 0,
                    onPressed: () => vm.selectCard(0),
                  ),
                  SizedBox(height: AppSpacing.s8),
                  AppSelectCard(
                    label: '정산 지출',
                    subText: '서브 텍스트',
                    isSelected: vm.selectedIndex == 1,
                    onPressed: () => vm.selectCard(1),
                  ),
                ],
              ),
            ),
          ),
          // 버튼이 키보드 위에 붙음
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.s20,
                right: AppSpacing.s20,
                bottom: AppSpacing.s20,
              ),
              child: AppButton(
                onPressed: vm.isSelectionValid
                    ? () => context.push(
                  AppRoutePath.EXPENSE_INPUT,
                  extra: vm.selectedExpenseType,
                )
                    : null,
                type: AppButtonType.primary,
                size: ButtonSize.xl,
                isFullWidth: true,
                label: '다음',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
