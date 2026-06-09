import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/expense/expense_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ExpenseHeader extends StatelessWidget {
  const ExpenseHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final formatter = NumberFormat('#,###');

    final selectedYearMonthRange = context.select<ExpenseViewModel, String>(
          (vm) => vm.selectedYearMonthRange,
    );
    final lastUpdatedText = context.select<ExpenseViewModel, String>(
          (vm) => vm.lastUpdatedText,
    );
    final isRefreshing = context.select<ExpenseViewModel, bool>(
          (vm) => vm.isRefreshing,
    );
    final monthTotalAmount = context.select<ExpenseViewModel, int>(
          (vm) => vm.expenseStatsCalendar?.monthTotalAmount ?? 0,
    );

    return Padding(
      padding: EdgeInsets.only(
        top: AppSpacing.s8,
        right: AppSpacing.s20,
        left: AppSpacing.s20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                selectedYearMonthRange,
                style: AppTypography.b2Regular.copyWith(
                  color: colors.forgroundColors.neutralSubtle,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: isRefreshing
                    ? null
                    : () => context.read<ExpenseViewModel>().refresh(),
                behavior: HitTestBehavior.opaque,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedRotation(
                      turns: isRefreshing ? 1 : 0,
                      duration: const Duration(seconds: 1),
                      child: Icon(
                        FluentIcons.arrow_counterclockwise_24_regular,
                        size: AppIconSize.icon14,
                        color: colors.forgroundColors.neutralSubtler,
                      ),
                    ),
                    SizedBox(width: AppSpacing.s2),
                    Text(
                      lastUpdatedText,
                      style: AppTypography.b2Regular.copyWith(
                        color: colors.forgroundColors.neutralSubtler,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.s8),
          Text(
            '${formatter.format(monthTotalAmount)}원',
            style: AppTypography.display1Bold.copyWith(
              color: colors.forgroundColors.neutral,
            ),
          ),
          SizedBox(height: AppSpacing.s16),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  type: AppButtonType.secondary,
                  size: ButtonSize.md,
                  label: '지출 등록',
                  onPressed: () => context.push(AppRoutePath.EXPENSE_FROM),
                ),
              ),
              SizedBox(width: AppSpacing.s6),
              Expanded(
                child: AppButton(
                  isFullWidth: true,
                  type: AppButtonType.secondary,
                  size: ButtonSize.md,
                  label: '정산 조회',
                  onPressed: () => context.go(AppRoutePath.SETTLEMENT),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}