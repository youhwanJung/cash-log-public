import 'package:cash_log_app/core/common_widget/calendar/app_calendar.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_calendar_response_dto.dart';
import 'package:cash_log_app/feature/presentation/expense/expense_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExpenseCalendarSection extends StatelessWidget {
  const ExpenseCalendarSection({super.key});

  @override
  Widget build(BuildContext context) {
    final expenseStatsCalendar =
    context.select<ExpenseViewModel, ExpenseStatsCalendarResponseDto?>(
          (vm) => vm.expenseStatsCalendar,
    );
    final selectedYearMonth = context.select<ExpenseViewModel, DateTime?>(
          (vm) => vm.selectedYearMonth,
    );

    return Padding(
      padding: EdgeInsets.only(
        top: AppSpacing.s24,
        right: AppSpacing.s20,
        left: AppSpacing.s20,
      ),
      child: Column(
        children: [
          AppCalendar(
            multiSelect: false,
            initialDate: selectedYearMonth ?? DateTime.now(),
            dayAmounts: Map.fromEntries(
              (expenseStatsCalendar?.days ?? []).map((e) {
                final day = int.tryParse(e.date.split('-').last) ?? 0;
                return MapEntry(day, e.totalAmount);
              }),
            ),
            onSingleChanged: (date) {
              final dateStr =
                  '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
              context.read<ExpenseViewModel>().setSelectedDate(date);
              context.read<ExpenseViewModel>().getExpenseStatsDaily(date: dateStr);
            },
          ),
          SizedBox(height: AppSpacing.s16),
        ],
      ),
    );
  }
}