// date_selection_section.dart

import 'package:cash_log_app/core/common_widget/button/app_ghost_button.dart';
import 'package:cash_log_app/core/common_widget/data_selection/app_date_selection.dart';
import 'package:cash_log_app/core/common_widget/title/app_section_title.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/feature/presentation/main/main_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class DateSelectionSection extends StatelessWidget {
  const DateSelectionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MainViewModel>();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: AppSpacing.s20,
        right: AppSpacing.s20,
        bottom: AppSpacing.s16,
        left: AppSpacing.s20,
      ),
      child: Column(
        children: [
          AppSectionTitle(
            title: '${DateTime.now().month}월',
            trailingWidget: AppGhostButton(
              onPressed: () {
                context.push(AppRoutePath.EXPENSE);
              },
              type: AppGhostButtonType.secondary,
              size: AppGhostButtonSize.sm,
              isFullWidth: false,
              isLoading: false,
              label: '더보기',
              suffixIcon: FluentIcons.chevron_right_24_regular,
            ),
          ),
          SizedBox(height: AppSpacing.s16),
          AppDateSelection(
            items: List.generate(7, (i) {
              final date = vm.weekDateTimes[i];
              final matchedItems = vm.expenseWeek?.where(
                    (e) => e.paymentDate.day == date.day &&
                    e.paymentDate.month == date.month &&
                    e.paymentDate.year == date.year,
              ).toList() ?? [];

              return AppDateSelectionResource(
                day: date.day,
                dayOfWeek: vm.daysOfWeek[i],
                items: matchedItems,
                type: vm.weekDates[i] == DateTime.now().day
                    ? CalendarDayItemType.today
                    : CalendarDayItemType.defaultType,
              );
            }),
            onDateSelected: (index) {
              final date = vm.weekDateTimes[index];
              final dateStr = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
              vm.setSelectDate(date);
              vm.getExpenseStatsDaily(date: dateStr);
            },
          ),
        ],
      ),
    );
  }
}