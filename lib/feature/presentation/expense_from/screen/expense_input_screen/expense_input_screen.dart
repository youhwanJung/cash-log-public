import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_alert_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/title/app_page_title.dart';
import 'package:cash_log_app/core/navigation/TabReselectNotifier.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_from_screen/expense_from_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/expense_input_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/widget/basic_info_optional_section.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/widget/basic_info_section.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ExpenseInputScreen extends StatefulWidget {
  const ExpenseInputScreen({super.key});

  @override
  State<ExpenseInputScreen> createState() => _ExpenseInputScreenState();
}

class _ExpenseInputScreenState extends State<ExpenseInputScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExpenseInputViewModel>().addListener(_onViewModelChanged);
    });
  }

  void _onViewModelChanged() {
    final vm = context.read<ExpenseInputViewModel>();
    if (vm.errorState != null) {
      final error = vm.errorState!;
      vm.clearErrorState();
      AppConfirmBottomSheet.show(
        context: context,
        type: AppConfirmBottomSheetType.error,
        title: error.title,
        message: error.message,
      );
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    final isSubmitEnabled = context.select<ExpenseInputViewModel, bool>(
          (vm) => vm.isSubmitEnabled,
    );
    final isCreateExpenseLoading = context.select<ExpenseInputViewModel, bool>(
          (vm) => vm.isCreateExpenseLoading,
    );
    final expenseType = context.select<ExpenseInputViewModel, ExpenseType?>(
          (vm) => vm.expenseType,
    );

    return Scaffold(
      backgroundColor: colors.backgroundColors.neutral,
      appBar: CommonAppBar(
        backgroundColor: colors.backgroundColors.neutral,
        type: AppBarType.subIcon,
        leadingWidget: AppGhostIcon(
          onPressed: () => context.pop(),
          type: AppGhostIconType.secondary,
          size: AppGhostIconSize.lg,
          isLoading: false,
          icon: FluentIcons.chevron_left_24_regular,
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.opaque,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: AppSpacing.s20,
                  right: AppSpacing.s20,
                  top: AppSpacing.s16,
                  bottom: AppSpacing.s20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppPageTitle(
                      title: Text(
                        '지출 정보 입력',
                        style: AppTypography.h1.copyWith(
                          color: colors.forgroundColors.neutral,
                        ),
                      ),
                      subText: '지출 정보를 입력한 후 정산할 친구를 선택해 주세요.',
                    ),
                    SizedBox(height: AppSpacing.s28),
                    const BasicInfoSection(),
                    SizedBox(height: AppSpacing.s8),
                    const BasicInfoOptionalSection(),
                  ],
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                  top: AppSpacing.s12,
                  left: AppSpacing.s20,
                  right: AppSpacing.s20,
                  bottom: AppSpacing.s12,
                ),
                child: AppButton(
                  onPressed: isSubmitEnabled && !isCreateExpenseLoading
                      ? () async {
                    if (expenseType == ExpenseType.personal) {
                      final result = await context.read<ExpenseInputViewModel>().createExpense();
                      if (!context.mounted) return;
                      if (result) {
                        AppAlertBottomSheet.show(
                          context: context,
                          icon: SizedBox(
                            width: 60,
                            height: 60,
                            child: Center(
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: colors.forgroundColors.primary,
                                ),
                                child: Center(
                                  child: Icon(
                                    FluentIcons.checkmark_24_filled,
                                    size: AppIconSize.icon28,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          title: '지출 등록 완료',
                          subText: '개인 지출 등록이 완료되었습니다.',
                          buttonLabel: '확인',
                          onButtonPressed: () {
                            context.read<TabReselectNotifier>().forceRefresh(0);
                            context.go(AppRoutePath.MAIN);
                          },
                        );
                      }
                    } else {
                      final result = await context.read<ExpenseInputViewModel>().createSettlement();
                      if (result) {
                        final initSettlement = context.read<ExpenseInputViewModel>().initSettlement;
                        context.push(AppRoutePath.EXPENSE_CONFIRM, extra: initSettlement);
                      } else {
                        // 에러 처리
                      }
                    }
                  }
                      : null,
                  type: AppButtonType.primary,
                  size: ButtonSize.xl,
                  isFullWidth: true,
                  isLoading: isCreateExpenseLoading,
                  label: expenseType == ExpenseType.personal ? '지출 등록' : '다음',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}