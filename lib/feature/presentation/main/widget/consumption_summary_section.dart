// consumption_summary_section.dart

import 'package:cash_log_app/core/common_widget/button/app_ghost_button.dart';
import 'package:cash_log_app/core/common_widget/title/app_section_title.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_response_dto.dart';
import 'package:cash_log_app/feature/presentation/main/main_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';


class ConsumptionSummarySection extends StatelessWidget {

  const ConsumptionSummarySection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    final nickname = context.select<MainViewModel, String?>(
        (vm) => vm.userInfo?.nickname,
    );

    final stats = context.select<MainViewModel, ExpenseStatsResponseDto?>(
          (vm) => vm.expenseStats,
    );

    final pendingCount = context.select<MainViewModel, int>(
          (vm) => vm.pendingSettlements?.length ?? 0,
    );

    final formatter = NumberFormat('#,###');

    final diff = stats?.diff.monthAmount ?? 0;
    final isIncrease = diff > 0;
    final absDiff = diff.abs();
    final formattedDiff = formatter.format(absDiff);

    return Padding(
      padding: EdgeInsets.only(
        top: AppSpacing.s16,
        right: AppSpacing.s20,
        left: AppSpacing.s20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppGhostButton(
            onPressed: () {
              context.push(AppRoutePath.EXPENSE);
            },
            type: AppGhostButtonType.primary,
            size: AppGhostButtonSize.md,
            isFullWidth: false,
            isLoading: false,
            label: '${nickname ?? '-'}님의 이번 달 소비',
            suffixIcon: FluentIcons.chevron_right_24_regular,
          ),
          RichText(
            text: TextSpan(
              style: AppTypography.display1Bold.copyWith(
                color: colors.forgroundColors.neutral,
              ),
              children: [
                const TextSpan(text: '총 '),
                TextSpan(
                  text: '${formatter.format(stats?.current.monthAmount ?? 0)}원',
                  style: AppTypography.display1Bold.copyWith(
                    color: colors.forgroundColors.primary,
                  ),
                ),
                const TextSpan(text: '을\n사용했어요'),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.s8),
          RichText(
            text: TextSpan(
              style: AppTypography.b2Regular.copyWith(
                color: colors.forgroundColors.neutralSubtler,
              ),
              children: [
                const TextSpan(text: '지난 달 대비 '),
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: Icon(
                    isIncrease
                        ? FluentIcons.caret_up_24_filled
                        : FluentIcons.caret_down_24_filled,
                    size: AppIconSize.icon12,
                    color: isIncrease
                        ? colors.forgroundColors.negative
                        : colors.forgroundColors.primary,
                  ),
                ),
                TextSpan(
                  text: formattedDiff,
                  style: AppTypography.b2Medium.copyWith(
                    color: isIncrease
                        ? colors.forgroundColors.negative
                        : colors.forgroundColors.primary,
                  ),
                ),
                TextSpan(
                  text: isIncrease ? '원을 더 사용했어요.' : '원을 덜 사용했어요.',
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.s24),
          AppSectionTitle(
            type: AppSectionTitleType.section,
            title: '미완료 정산',
            count: pendingCount,
            trailingWidget: AppGhostButton(
              onPressed: () {
                context.go(AppRoutePath.SETTLEMENT);
              },
              type: AppGhostButtonType.secondary,
              size: AppGhostButtonSize.sm,
              isFullWidth: false,
              isLoading: false,
              label: '더보기',
              suffixIcon: FluentIcons.chevron_right_24_regular,
            ),
            onTrailingTap: () {
            },
          ),
          SizedBox(height: AppSpacing.s8),
        ],
      ),
    );
  }
}