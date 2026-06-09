// settlement_card.dart
import 'package:cash_log_app/core/common_widget/avatar/app_avatar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/label/app_label.dart';
import 'package:cash_log_app/core/common_widget/progress_step/app_progress_step.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_response_dto.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

class SettlementCard extends StatelessWidget {
  final SettlementResponseDto item;
  final VoidCallback? onTap;
  final VoidCallback? onSendPressed;
  final String? myUuid;
  final bool? isSettlementConfirmLoading;

  const SettlementCard({
    super.key,
    required this.item,
    this.onTap,
    this.onSendPressed,
    this.myUuid,
    this.isSettlementConfirmLoading,
  });

  bool get _isCompleted => item.settlementStatus == 'COMPLETED';

  String get _formattedAmount {
    final amount = item.totalAmount.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]},',
    );
    return '$amount원';
  }

  String get _formattedDueDate {
    try {
      final date = DateTime.parse(item.dueDate);
      return '${date.year}.${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}';
    } catch (_) {
      return item.dueDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    const double avatarSize = 24.0;
    const double borderWidth = 0.0;
    const double maxStackWidth = 72.0;
    final filteredParticipants = item.participants
        .where((p) => p.userId != myUuid)
        .toList();
    final int avatarCount = filteredParticipants.length;
    final double overlap = avatarCount > 1
        ? ((maxStackWidth - avatarSize) / (avatarCount - 1)).clamp(8.0, 16.0)
        : 0.0;
    final double stackWidth = avatarSize + (avatarCount - 1) * overlap + borderWidth * 2;

    final filteredTotal = filteredParticipants.length;
    final filteredPaid = filteredParticipants
        .where((p) => p.paymentStatus.toUpperCase() == 'PAID')
        .length;



    final avatarStack = SizedBox(
      width: stackWidth,
      height: avatarSize + borderWidth * 2,
      child: Stack(
        children: List.generate(avatarCount, (index) {
          return Positioned(
            left: index * overlap,
            child: AppAvatar(
              imageUrl: filteredParticipants[index].userProfileImageUrl,
              type: AppAvatarType.placeholder,
              size: AppAvatarSize.sm,
            ),
          );
        }),
      ),
    );

    final deadlineRow = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "정산마감",
          style: AppTypography.b3Regular.copyWith(
            color: colors.forgroundColors.neutralSubtler,
          ),
        ),
        SizedBox(width: AppSpacing.s4),
        Text(
          _formattedDueDate,
          style: AppTypography.b3Regular.copyWith(
            color: colors.forgroundColors.neutralSubtle,
          ),
        ),
      ],
    );

    final nameText = Text(
      filteredParticipants.isEmpty
          ? ''
          : filteredParticipants.length == 1
          ? filteredParticipants[0].userName
          : "${filteredParticipants[0].userName} 외 ${filteredParticipants.length - 1}명",
      style: AppTypography.b3Regular.copyWith(
        color: colors.forgroundColors.neutral,
      ),
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.only(
          left: AppSpacing.s20,
          right: AppSpacing.s20,
          top: AppSpacing.s16,
          bottom: AppSpacing.s16,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.r12),
          color: colors.surfaceColors.subtle,
          boxShadow: [
            BoxShadow(
              color: colors.shadowColors.neutral.withValues(alpha: 0.02),
              offset: const Offset(0, 20),
              blurRadius: 30,
              spreadRadius: 0,
            ),
          ],
        ),
        width: double.infinity,
        child: Column(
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
                  item.settlementName,
                  style: AppTypography.b2Regular.copyWith(
                    color: colors.forgroundColors.neutralSubtle,
                  ),
                ),
                const Spacer(),
                Icon(
                  FluentIcons.chevron_right_24_regular,
                  size: AppIconSize.icon16,
                  color: colors.forgroundColors.neutralSubtler,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.s6),
            Text(
              _formattedAmount,
              style: AppTypography.display2Bold.copyWith(
                color: colors.forgroundColors.neutral,
              ),
            ),
            SizedBox(height: AppSpacing.s6),
            AppProgressStep(
              label: '$filteredPaid/$filteredTotal명 완료',
              progress: filteredTotal > 0
                  ? filteredPaid / filteredTotal
                  : 0.0,
              state: _isCompleted
                  ? AppProgressStepState.complete
                  : AppProgressStepState.active,
            ),
            SizedBox(height: AppSpacing.s12),
            LayoutBuilder(
              builder: (context, constraints) {
                final double totalMinWidth = stackWidth + AppSpacing.s8 + 120.0 + AppSpacing.s8;
                final bool isNarrow = constraints.maxWidth < totalMinWidth;

                if (isNarrow) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          avatarStack,
                          SizedBox(width: AppSpacing.s8),
                          nameText,
                        ],
                      ),
                      SizedBox(height: AppSpacing.s4),
                      Align(
                        alignment: Alignment.centerRight,
                        child: deadlineRow,
                      ),
                    ],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    avatarStack,
                    SizedBox(width: AppSpacing.s8),
                    nameText,
                    const Spacer(),
                    deadlineRow,
                  ],
                );
              },
            ),
            if (onSendPressed != null) ...[
              SizedBox(height: AppSpacing.s12),
              AppButton(
                isLoading: isSettlementConfirmLoading ?? false,
                isFullWidth: true,
                type: AppButtonType.secondary,
                size: ButtonSize.md,
                label: '바로보내기',
                onPressed: onSendPressed,
              ),
            ],
          ],
        ),
      ),
    );
  }
}