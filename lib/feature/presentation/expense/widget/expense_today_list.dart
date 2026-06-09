import 'package:cash_log_app/core/common_widget/chip/app_chip.dart';
import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/drop_down_menu/app_drop_down_menu.dart';
import 'package:cash_log_app/core/common_widget/list/app_list_item.dart';
import 'package:cash_log_app/core/common_widget/select_box/app_ghost_select_box.dart';
import 'package:cash_log_app/core/common_widget/title/app_section_title.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/core/util/app_category.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_daily_response_dto.dart';
import 'package:cash_log_app/feature/presentation/expense/expense_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense/widget/expense_daily_list.dart';
import 'package:cash_log_app/feature/presentation/expense/widget/expense_detail_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ExpenseTodayList extends StatelessWidget {
  const ExpenseTodayList({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Padding(
      padding: EdgeInsets.only(
        right: AppSpacing.s20,
        bottom: AppSpacing.s16,
        left: AppSpacing.s20,
      ),
      child: Selector<ExpenseViewModel, (List<ExpenseStatsDailyResponseDto>?, bool, ExpenseSortType, AppCategory)>(
        selector: (_, vm) => (
        vm.filteredTodayExpenseStatsList,
        vm.isTodaySortOpen,
        vm.selectedTodaySort,
        vm.selectedCategory,
        ),
        builder: (context, data, _) {
          final (todayList, isTodaySortOpen, selectedTodaySort, selectedCategory) = data;
          final formatter = NumberFormat('#,###');
          final items = todayList ?? [];

          return Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppSpacing.s20),
                  AppSectionTitle(
                    type: AppSectionTitleType.section,
                    title: '전체 지출',
                    trailingWidget: AppGhostSelectBox(
                      label: selectedTodaySort.label,
                      isOpen: isTodaySortOpen,
                      onPressed: () =>
                          context.read<ExpenseViewModel>().toggleTodaySort(),
                    ),
                  ),
                  SizedBox(height: AppSpacing.s16),

                  // ── 카테고리 칩 필터 ──
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: AppCategory.values.map((category) {
                        return Padding(
                          padding: EdgeInsets.only(right: AppSpacing.s6),
                          child: AppChip(
                            variant: AppChipVariant.choice,
                            label: category.label,
                            dotColor: category.color(colors),
                            showDotBorder: category.showDotBorder,
                            type: selectedCategory == category
                                ? AppChipType.selected
                                : AppChipType.defaultType,
                            onPressed: () => context
                                .read<ExpenseViewModel>()
                                .selectCategory(category),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  SizedBox(height: AppSpacing.s16),

                  // ── '오늘' 헤더 ──
                  SizedBox(
                    height: 28,
                    child: Row(
                      children: [
                        Text(
                          '오늘',
                          style: AppTypography.b2Medium.copyWith(
                            color: colors.forgroundColors.neutralSubtle,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSpacing.s6),
                  AppDivider(height: 1, direction: DividerDirection.horizontal),
                  SizedBox(height: AppSpacing.s6),

                  // ── 오늘 지출 리스트 ──
                  if (items.isEmpty)
                    SizedBox(
                      height: 80,
                      child: Center(
                        child: Text(
                          '소비 내역이 없습니다.',
                          style: AppTypography.b3Regular.copyWith(
                            color: colors.forgroundColors.neutralSubtlest,
                          ),
                        ),
                      ),
                    )
                  else
                    Column(
                      children: items.map((item) {
                        final category = AppCategory.fromServerKey(item.category);
                        return AppListItem(
                          label: item.name,
                          padding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
                          subTexts: [item.createdAt.substring(0, 10)],
                          leadingWidget: CategoryDot(
                            category: category,
                            colors: colors,
                          ),
                          trailingWidget: AmountTrailing(
                            amount: item.amount,
                            runningTotal: item.runningTotal,
                            formatter: formatter,
                            colors: colors,
                          ),
                          onPressed: () async {
                            final vm = context.read<ExpenseViewModel>();
                            final success = await vm.getExpenseDetail(item.expenseId);
                            if (success && context.mounted) {
                              ExpenseDetailBottomSheet.show(context: context);
                            }
                          },
                        );
                      }).toList(),
                    ),
                ],
              ),

              // 드롭다운 — 항상 최상단 레이어
              if (isTodaySortOpen)
                Positioned(
                  top: AppSpacing.s20 + 28,
                  right: 0,
                  child: AppDropdownMenu<ExpenseSortType>(
                    selectedValue: selectedTodaySort,
                    items: const [
                      AppDropdownItem(value: ExpenseSortType.storeName, label: '이름순'),
                      AppDropdownItem(value: ExpenseSortType.paymentDate, label: '최신순'),
                      AppDropdownItem(value: ExpenseSortType.totalAmount, label: '금액순'),
                    ],
                    onSelected: (value) {
                      context.read<ExpenseViewModel>().selectTodaySort(value);
                      context.read<ExpenseViewModel>().toggleTodaySort();
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}