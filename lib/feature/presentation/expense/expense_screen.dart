import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_wheel_picker_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/expense/expense_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense/widget/expense_calendar_section.dart';
import 'package:cash_log_app/feature/presentation/expense/widget/expense_daily_list.dart';
import 'package:cash_log_app/feature/presentation/expense/widget/expense_header.dart';
import 'package:cash_log_app/feature/presentation/expense/widget/expense_today_list.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ExpenseScreen extends StatefulWidget {
  const ExpenseScreen({super.key});

  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          context.read<ExpenseViewModel>().addListener(_onViewModelChanged);
          context.read<ExpenseViewModel>().getExpenseStatsCalendar();
          context.read<ExpenseViewModel>().getExpenseStatsDaily();
          context.read<ExpenseViewModel>().getTodayStatsDaily();
        }
      });
    });
  }

  void _onViewModelChanged() {
    final vm = context.read<ExpenseViewModel>();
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
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
      backgroundColor: colors.backgroundColors.normal,
      appBar: CommonAppBar(
        type: AppBarType.subIcon,
        leadingWidget: AppGhostIcon(
          onPressed: () => context.pop(),
          type: AppGhostIconType.secondary,
          size: AppGhostIconSize.lg,
          isLoading: false,
          icon: FluentIcons.chevron_left_24_regular,
        ),
        centerWidget: _AppBarTitle(),
      ),
      body: const SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExpenseHeader(),
            ExpenseCalendarSection(),
            ExpenseDailyList(),
            AppDivider(type: DividerType.section, height: 8, direction: DividerDirection.horizontal),
            ExpenseTodayList(),
          ],
        ),
      ),
    );
  }
}

/// 앱바 중앙 년/월 선택 타이틀
class _AppBarTitle extends StatelessWidget {
  const _AppBarTitle();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return GestureDetector(
      onTap: () => _showYearMonthPicker(context),
      child: Selector<ExpenseViewModel, DateTime?>(
        selector: (_, vm) => vm.selectedYearMonth,
        builder: (context, selectedYearMonth, _) {
          final displayDate = selectedYearMonth ?? DateTime.now();
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${displayDate.year}년 ${displayDate.month}월',
                style: AppTypography.h4Medium.copyWith(
                  color: colors.forgroundColors.neutral,
                ),
              ),
              SizedBox(width: AppSpacing.s4),
              Icon(
                FluentIcons.chevron_down_24_regular,
                size: AppIconSize.icon16,
                color: colors.forgroundColors.neutralSubtler,
              ),
            ],
          );
        },
      ),
    );
  }

  void _showYearMonthPicker(BuildContext context) {
    const startYear = 2000;
    final currentDate =
        context.read<ExpenseViewModel>().selectedYearMonth ?? DateTime.now();

    AppWheelPickerBottomSheet.show(
      context: context,
      title: '년/월 선택',
      buttonLabel: '확인',
      columns: [
        AppWheelColumn(
          items: List.generate(50, (i) => '${startYear + i}'),
          initialIndex: currentDate.year - startYear,
        ),
        AppWheelColumn(
          items: List.generate(12, (i) => (i + 1).toString().padLeft(2, '0')),
          initialIndex: currentDate.month - 1,
        ),
      ],
      onConfirm: (indices) async {
        context.read<ExpenseViewModel>().setSelectedMonth(
          DateTime(startYear + indices[0], indices[1] + 1),
        );
      },
    );
  }
}