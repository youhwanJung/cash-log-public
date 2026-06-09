import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

enum NotificationItemState {
  defaultState,
  newState,
  disabled,
}

class NotificationItem extends StatelessWidget {
  final String title;
  final String subTitle;
  final String time;
  final NotificationItemState state;
  final NotificationType type;
  final VoidCallback? onTap; // 추가

  const NotificationItem({
    super.key,
    required this.title,
    required this.subTitle,
    required this.time,
    required this.type,
    this.state = NotificationItemState.defaultState,
    this.onTap, // 추가
  });

  @override
  Widget build(BuildContext context) {
    final isNew = state == NotificationItemState.newState;
    final isDisabled = state == NotificationItemState.disabled;
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Opacity(
      opacity: isDisabled ? 0.4 : 1,
      child: Material(
        color: isNew ? colors.surfaceColors.primarySubtler : colors.backgroundColors.normal,
        child: InkWell(
          onTap: isDisabled ? null : onTap, // disabled면 터치 막음
          child: Container(
            padding: EdgeInsets.only(
              left: AppSpacing.s20,
              right: AppSpacing.s20,
              top: AppSpacing.s16,
              bottom: AppSpacing.s16,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  type.icon,
                  color: type.color,
                  size: AppIconSize.icon18,
                ),
                const SizedBox(width: AppSpacing.s8),
                /// 텍스트 영역
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        subTitle,
                        style: AppTypography.c2Regular.copyWith(
                          color: colors.forgroundColors.neutralSubtler,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s2),
                      Text(
                        title,
                        style: AppTypography.label1Medium.copyWith(
                          color: colors.forgroundColors.neutral,
                        ),
                      ),
                    ],
                  ),
                ),

                /// 시간
                Text(
                  time,
                  style: AppTypography.c2Regular.copyWith(
                    color: colors.forgroundColors.neutralSubtlest,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum NotificationType {
  SETTLEMENT_COMPLETE,
  SETTLEMENT_REQUEST,
  FRIEND_ACCEPTED,
  FRIEND_REQUEST;

  IconData get icon {
    switch (this) {
      case NotificationType.SETTLEMENT_COMPLETE:
        return Icons.check_circle;
      case NotificationType.SETTLEMENT_REQUEST:
        return Icons.attach_money;
      case NotificationType.FRIEND_ACCEPTED:
        return Icons.person_add;
      case NotificationType.FRIEND_REQUEST:
        return Icons.person_add_alt_1;
    }
  }

  Color get color {
    switch (this) {
      case NotificationType.SETTLEMENT_COMPLETE:
        return Colors.green;
      case NotificationType.SETTLEMENT_REQUEST:
        return Colors.orange;
      case NotificationType.FRIEND_ACCEPTED:
        return Colors.blue;
      case NotificationType.FRIEND_REQUEST:
        return Colors.purple;
    }
  }
}