// daily_list_section.dart

import 'package:cash_log_app/core/common_widget/button/app_ghost_button.dart';
import 'package:cash_log_app/core/common_widget/list/app_list_item.dart';
import 'package:cash_log_app/core/common_widget/title/app_section_title.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_daily_response_dto.dart';
import 'package:cash_log_app/feature/presentation/main/main_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class DailyListSection extends StatelessWidget {
  const DailyListSection({super.key});

  static const int _scrollThreshold = 6;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    final dailyList = context.select<MainViewModel, List<ExpenseStatsDailyResponseDto>?>(
        (vm) => vm.selectExpenseStatsDailyList,
    );

    final selectDate = context.select<MainViewModel, DateTime>(
        (vm) => vm.selectDate
    );

    final formatter = NumberFormat('#,###');

    final d = selectDate.day;
    final weekdays = ['월', '화', '수', '목', '금', '토', '일'];
    final weekday = weekdays[selectDate.weekday - 1];
    final title = '$d일 $weekday요일';

    final needsScroll = (dailyList?.length ?? 0) >= _scrollThreshold;
    final itemList = dailyList?.map((item) => AppListItem(
      type: AppListItemType.defaultType,
      label: item.name,
      subTexts: [item.createdAt.substring(0, 10)], // "2026-03-17"
      trailingLabel: '${formatter.format(item.amount).toString()}원',
      trailingSubText: '${formatter.format(item.runningTotal).toString()}원',
      onPressed: () {},
    )).toList() ?? [];

    final isEmpty = itemList.isEmpty;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: AppSpacing.s16,
        right: AppSpacing.s20,
        bottom: AppSpacing.s12,
        left: AppSpacing.s20,
      ),
      child: Column(
        children: [
          AppSectionTitle(
            type: AppSectionTitleType.list,
            title: title,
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
            onTrailingTap: () {},
          ),
          SizedBox(height: AppSpacing.s4),
          isEmpty
              ? SizedBox(
                height: 80,
                child: Center(
                  child: Text(
                    '소비 내역이 없습니다.',
                    style: AppTypography.b3Regular.copyWith(
                        color: colors.forgroundColors.neutralSubtlest
                    ),
                  ),
                ),
              )
              : needsScroll
              ? SizedBox(
            height: 390,
            child: SingleChildScrollView(
              child: Column(children: itemList),
            ),
          )
              : Column(children: itemList),
        ],
      ),
    );
  }
}