import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/progress_step/app_progress_step.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_response_dto.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SettlementCardItem extends StatelessWidget {
  final SettlementResponseDto item;

  const SettlementCardItem({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    /// 금액 포맷
    final formatter = NumberFormat('#,###');
    final formattedAmount = formatter.format(item.totalAmount);

    /// 진행 상태 계산
    final total = item.totalParticipants;
    final paidCount = item.participants
        .where((e) => e.paymentStatus == 'PAID')
        .length;

    final progress = total == 0 ? 0.0 : paidCount / total;

    /// 상태 텍스트
    final isCompleted = item.settlementStatus == 'COMPLETED';

    /// 날짜 포맷
    String formattedDate = '';
    try {
      final date = DateTime.parse(item.dueDate);
      formattedDate = DateFormat('yyyy.MM.dd').format(date);
    } catch (_) {
      formattedDate = item.dueDate.split('T').first;
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: AppSpacing.s16,
        right: AppSpacing.s20,
        bottom: AppSpacing.s16,
        left: AppSpacing.s20,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.r12),
        color: colors.surfaceColors.subtle,
        boxShadow: [
          BoxShadow(
            color: colors.shadowColors.neutral,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 정산 이름
          Text(
            item.settlementName,
            style: AppTypography.b2Regular.copyWith(
              color: colors.forgroundColors.neutralSubtle,
            ),
          ),

          SizedBox(height: AppSpacing.s4),

          /// 총 금액
          Text(
            '$formattedAmount원',
            style: AppTypography.display2Bold.copyWith(
              color: colors.forgroundColors.neutral,
            ),
          ),

          SizedBox(height: AppSpacing.s6),

          /// 진행률
          AppProgressStep(
            label: '$paidCount명 완료',
            progress: progress,
          ),

          SizedBox(height: AppSpacing.s8),

          /// 하단 정보
          Row(
            children: [
              /// 상태
              Text(
                isCompleted ? "정산완료" : "정산중",
                style: AppTypography.c2Regular.copyWith(
                  color: colors.forgroundColors.neutralSubtler,
                ),
              ),

              SizedBox(width: AppSpacing.s4),

              /// 인원
              Text(
                "$paidCount/$total",
                style: AppTypography.c2Regular.copyWith(
                  color: colors.forgroundColors.neutralSubtle,
                ),
              ),

              SizedBox(width: AppSpacing.s4),

              AppDivider(
                type: DividerType.strong,
                direction: DividerDirection.vertical,
                height: 12,
              ),

              SizedBox(width: AppSpacing.s4),

              /// 마감 텍스트
              Text(
                "정산마감",
                style: AppTypography.c2Regular.copyWith(
                  color: colors.forgroundColors.neutralSubtler,
                ),
              ),

              SizedBox(width: AppSpacing.s4),

              /// 날짜
              Text(
                formattedDate,
                style: AppTypography.c2Regular.copyWith(
                  color: colors.forgroundColors.neutralSubtle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}