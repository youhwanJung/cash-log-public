import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/drop_down_menu/app_drop_down_menu.dart';
import 'package:cash_log_app/core/common_widget/list/app_list_item.dart';
import 'package:cash_log_app/core/common_widget/select_box/app_ghost_select_box.dart';
import 'package:cash_log_app/core/common_widget/title/app_section_title.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/core/util/app_category.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_daily_response_dto.dart';
import 'package:cash_log_app/feature/presentation/expense/expense_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense/widget/expense_detail_bottom_sheet.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ExpenseDailyList extends StatefulWidget {
  const ExpenseDailyList({super.key});

  @override
  State<ExpenseDailyList> createState() => _ExpenseDailyListState();
}

class _ExpenseDailyListState extends State<ExpenseDailyList> {
  OverlayEntry? _dropdownEntry;

  void _showDropdown(BuildContext btnContext, ExpenseViewModel vm) {
    if (_dropdownEntry != null) {
      _closeDropdown(vm);
      return;
    }

    final renderBox = btnContext.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);

    _dropdownEntry = OverlayEntry(
      builder: (_) => Material(
        color: Colors.transparent,
        child: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                onTap: () => _closeDropdown(vm),
                behavior: HitTestBehavior.opaque,
                child: const SizedBox.shrink(),
              ),
            ),
            Positioned(
              top: offset.dy + renderBox.size.height + 4,
              right: AppSpacing.s20,
              child: AppDropdownMenu<ExpenseSortType>(
                selectedValue: vm.selectedExpenseSort,
                items: const [
                  AppDropdownItem(value: ExpenseSortType.storeName, label: '이름순'),
                  AppDropdownItem(value: ExpenseSortType.paymentDate, label: '최신순'),
                  AppDropdownItem(value: ExpenseSortType.totalAmount, label: '금액순'),
                ],
                onSelected: (value) {
                  vm.selectExpenseSort(value);
                  _closeDropdown(vm);
                },
              ),
            ),
          ],
        ),
      ),
    );

    Overlay.of(context).insert(_dropdownEntry!);
    vm.toggleExpenseSort();
    setState(() {});
  }

  void _closeDropdown(ExpenseViewModel vm) {
    _dropdownEntry?.remove();
    _dropdownEntry = null;
    if (vm.isExpenseSortOpen) vm.toggleExpenseSort();
    setState(() {});
  }

  @override
  void dispose() {
    _dropdownEntry?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final formatter = NumberFormat('#,###');

    final selectedDateLabel = context.select<ExpenseViewModel, String>(
          (vm) => vm.selectedDateLabel,
    );

    return Selector<ExpenseViewModel, (bool, List<ExpenseStatsDailyResponseDto>?, ExpenseSortType)>(
      selector: (_, vm) => (
      vm.isDateExpanded(selectedDateLabel),
      vm.selectExpenseStatsDailyList,
      vm.selectedExpenseSort,
      ),
      builder: (context, data, _) {
        final (isExpanded, dailyList, selectedExpenseSort) = data;
        final items = dailyList ?? [];
        const maxVisible = 3;
        final visibleItems = isExpanded ? items : items.take(maxVisible).toList();

        return Padding(
          padding: EdgeInsets.only(
            right: AppSpacing.s20,
            bottom: items.isEmpty ? 0 : AppSpacing.s16,
            left: AppSpacing.s20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: AppSpacing.s16),
              AppSectionTitle(
                type: AppSectionTitleType.section,
                title: selectedDateLabel,
                trailingWidget: Builder(
                  builder: (btnContext) => AppGhostSelectBox(
                    label: selectedExpenseSort.label,
                    isOpen: _dropdownEntry != null,
                    onPressed: () {
                      _showDropdown(btnContext, context.read<ExpenseViewModel>());
                    },
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.s8),
              AppDivider(height: 1, direction: DividerDirection.horizontal),
              SizedBox(height: AppSpacing.s2),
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
                ClipRect(
                  child: AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOut,
                    alignment: Alignment.topCenter,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: visibleItems.map((item) {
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
                            isNegative: true,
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
                  ),
                ),
              if (items.length > maxVisible)
                GestureDetector(
                  onTap: () => context
                      .read<ExpenseViewModel>()
                      .toggleDateExpanded(selectedDateLabel),
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isExpanded ? '접기' : '더보기',
                        style: AppTypography.label3Regular.copyWith(
                          color: colors.forgroundColors.neutralSubtler,
                        ),
                      ),
                      SizedBox(width: AppSpacing.s4),
                      AnimatedRotation(
                        turns: isExpanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          FluentIcons.chevron_down_24_regular,
                          size: AppIconSize.icon14,
                          color: colors.forgroundColors.neutralSubtler,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// 카테고리 색상 점 위젯 (공통 재사용)
class CategoryDot extends StatelessWidget {
  CategoryDot({super.key, required this.category, required this.colors});

  final AppCategory category;
  final AppColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: category.color(colors),
            border: category == AppCategory.unclassified
                ? Border.all(
              color: colors.borderColors.neutralStrong,
              width: 1,
            )
                : null,
          ),
        ),
        SizedBox(width: AppSpacing.s6),
      ],
    );
  }
}

/// 금액 + 누계 trailing 위젯 (공통 재사용)
class AmountTrailing extends StatelessWidget {
  AmountTrailing({
    super.key,
    required this.amount,
    required this.runningTotal,
    this.isNegative = false,
    required this.formatter,
    required this.colors,
  });

  final int amount;
  final int runningTotal;
  final bool isNegative;
  final NumberFormat formatter;
  final AppColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '${isNegative ? '-' : ''}${formatter.format(amount)}원',
          style: AppTypography.label1Medium.copyWith(
            color: colors.forgroundColors.neutral,
          ),
        ),
        SizedBox(height: AppSpacing.s2),
        Text(
          '${formatter.format(runningTotal)}원',
          style: AppTypography.c2Regular.copyWith(
            color: colors.forgroundColors.neutralSubtler,
          ),
        ),
      ],
    );
  }
}