import 'package:cash_log_app/core/common_widget/avatar/app_avatar.dart';
import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/label/app_label.dart';
import 'package:cash_log_app/core/common_widget/progress_step/app_progress_step.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:flutter/material.dart';

class SettlementDetailHeader extends StatelessWidget {
  final CreateSettlementResponseDto settlement;
  final String? myUuid;

  const SettlementDetailHeader({
    super.key,
    required this.settlement,
    this.myUuid,
  });

  bool get _isCompleted => settlement.settlementStatus == 'COMPLETED';

  String get _formattedAmount {
    final amount = (settlement.totalAmount ?? 0).toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]},',
    );
    return '$amount원';
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    return '${date.year}.${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final filteredParticipants = (settlement.participants ?? [])
        .where((p) => p.userId != myUuid)
        .toList();

    final int avatarCount = filteredParticipants.length;
    final int paidCount = filteredParticipants
        .where((p) => p.paymentStatus == 'PAID')
        .length;

    const double avatarSize = 24.0;
    const double borderWidth = 2.0;
    const double maxStackWidth = 72.0;
    final double overlap = avatarCount > 1
        ? ((maxStackWidth - avatarSize) / (avatarCount - 1)).clamp(8.0, 16.0)
        : 0.0;
    final double stackWidth = avatarSize + (avatarCount - 1) * overlap + borderWidth * 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppLabel(
              label: _isCompleted ? '정산완료' : '정산대기',
              size: AppLabelSize.md,
              color: _isCompleted ? AppLabelColor.indigo : AppLabelColor.teal,
            ),
            SizedBox(width: AppSpacing.s6),
            Text(
              settlement.settlementName ?? '-',
              style: AppTypography.b2Regular.copyWith(
                color: colors.forgroundColors.neutralSubtle,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.s4),
        Text(
          _formattedAmount,
          style: AppTypography.display2Bold.copyWith(
            color: colors.forgroundColors.neutral,
          ),
        ),
        SizedBox(height: AppSpacing.s8),
        LayoutBuilder(
          builder: (context, constraints) {
            final isOverflow = _willOverflow(constraints, colors);

            if (!isOverflow) {
              return _buildSingleRow(colors);
            } else {
              return _buildTwoRows(colors);
            }
          },
        ),
        SizedBox(height: AppSpacing.s12),
        AppProgressStep(
          label: '$paidCount/${filteredParticipants.length}명 완료',
          progress: avatarCount > 0 ? paidCount / avatarCount : 0.0,
          state: _isCompleted ? AppProgressStepState.complete : AppProgressStepState.active,
        ),
        SizedBox(height: AppSpacing.s8),
        Row(
          children: [
            SizedBox(
              width: stackWidth,
              height: avatarSize + borderWidth * 2,
              child: Stack(
                children: List.generate(avatarCount, (index) {
                  return Positioned(
                    left: index * overlap,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: colors.backgroundColors.normal, width: borderWidth),
                      ),
                      child: AppAvatar(
                        imageUrl: filteredParticipants[index].userProfileImageUrl,
                        type: AppAvatarType.placeholder,
                        size: AppAvatarSize.sm,
                      ),
                    ),
                  );
                }),
              ),
            ),
            SizedBox(width: AppSpacing.s8),
            Text(
              '${filteredParticipants.length}명 참여',
              style: AppTypography.b3Regular.copyWith(color: colors.forgroundColors.neutral),
            ),
          ],
        ),
      ],
    );
  }
  Widget _buildSingleRow(AppColorScheme colors) {
    return Row(
      children: [
        Text('정산자', style: AppTypography.b2Regular.copyWith(color: colors.forgroundColors.neutralSubtler)),
        SizedBox(width: AppSpacing.s4),
        Text(settlement.payerUserName ?? '-', style: AppTypography.b2Regular.copyWith(color: colors.forgroundColors.neutral)),
        SizedBox(width: AppSpacing.s8),
        AppDivider(height: 12, type: DividerType.strong, direction: DividerDirection.vertical),
        SizedBox(width: AppSpacing.s8),
        Text('생성일', style: AppTypography.b2Regular.copyWith(color: colors.forgroundColors.neutralSubtler)),
        SizedBox(width: AppSpacing.s4),
        Text(_formatDate(settlement.createdDate), style: AppTypography.b2Regular.copyWith(color: colors.forgroundColors.neutral)),
        SizedBox(width: AppSpacing.s8),
        AppDivider(height: 12, type: DividerType.strong, direction: DividerDirection.vertical),
        SizedBox(width: AppSpacing.s8),
        Text('마감일', style: AppTypography.b2Regular.copyWith(color: colors.forgroundColors.neutralSubtler)),
        SizedBox(width: AppSpacing.s4),
        Text(_formatDate(settlement.dueDate), style: AppTypography.b2Regular.copyWith(color: colors.forgroundColors.neutral)),
      ],
    );
  }

  Widget _buildTwoRows(AppColorScheme colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('정산자', style: AppTypography.b2Regular.copyWith(color: colors.forgroundColors.neutralSubtler)),
            SizedBox(width: AppSpacing.s4),
            Text(settlement.payerUserName ?? '-', style: AppTypography.b2Regular.copyWith(color: colors.forgroundColors.neutral)),
            SizedBox(width: AppSpacing.s8),
            AppDivider(height: 12, type: DividerType.strong, direction: DividerDirection.vertical),
          ],
        ),
        SizedBox(height: AppSpacing.s4),
        Row(
          children: [
            Text('생성일', style: AppTypography.b2Regular.copyWith(color: colors.forgroundColors.neutralSubtler)),
            SizedBox(width: AppSpacing.s4),
            Text(_formatDate(settlement.createdDate), style: AppTypography.b2Regular.copyWith(color: colors.forgroundColors.neutral)),
            SizedBox(width: AppSpacing.s8),
            AppDivider(height: 12, type: DividerType.strong, direction: DividerDirection.vertical),
            SizedBox(width: AppSpacing.s8),
            Text('마감일', style: AppTypography.b2Regular.copyWith(color: colors.forgroundColors.neutralSubtler)),
            SizedBox(width: AppSpacing.s4),
            Text(_formatDate(settlement.dueDate), style: AppTypography.b2Regular.copyWith(color: colors.forgroundColors.neutral)),
          ],
        ),
      ],
    );
  }

  bool _willOverflow(BoxConstraints constraints, AppColorScheme colors) {
    double totalWidth = 0;

    double measureText(String text, TextStyle style) {
      final tp = TextPainter(
        text: TextSpan(text: text, style: style),
        maxLines: 1,
        textDirection: TextDirection.ltr,
      )..layout();
      return tp.width;
    }

    final labelStyle = AppTypography.b2Regular.copyWith(
      color: colors.forgroundColors.neutralSubtler,
    );
    final valueStyle = AppTypography.b2Regular.copyWith(
      color: colors.forgroundColors.neutral,
    );

    totalWidth += measureText('정산자', labelStyle);
    totalWidth += AppSpacing.s4;
    totalWidth += measureText(settlement.payerUserName ?? '-', valueStyle);

    totalWidth += AppSpacing.s8 + 12 + AppSpacing.s8; // divider 포함

    totalWidth += measureText('생성일', labelStyle);
    totalWidth += AppSpacing.s4;
    totalWidth += measureText(_formatDate(settlement.createdDate), valueStyle);

    totalWidth += AppSpacing.s8 + 12 + AppSpacing.s8;

    totalWidth += measureText('마감일', labelStyle);
    totalWidth += AppSpacing.s4;
    totalWidth += measureText(_formatDate(settlement.dueDate), valueStyle);

    return totalWidth > constraints.maxWidth;
  }
}