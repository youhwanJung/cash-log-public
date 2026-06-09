// notification_screen.dart

import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/notification_list/notification_item.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_response_dto.dart';
import 'package:cash_log_app/feature/presentation/notification/notification_view_model.dart';
import 'package:cash_log_app/feature/presentation/notification/skeleton/notification_screen_skeleton.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      context.read<NotificationViewModel>().addListener(_onViewModelChanged);
      await context.read<NotificationViewModel>().init();
    });
  }

  void _onViewModelChanged() {
    final vm = context.read<NotificationViewModel>();
    if (vm.errorState != null) {
      final error = vm.errorState!;
      vm.clearErrorState();
      AppConfirmBottomSheet.show(
        context: context,
        type: AppConfirmBottomSheetType.error,
        title: error.title,
        message: error.message,
      );
    }
  }


  @override
  void dispose() {
    super.dispose();
  }

  NotificationType _mapType(String type) {
    switch (type) {
      case 'SETTLEMENT_COMPLETE':
        return NotificationType.SETTLEMENT_COMPLETE;
      case 'SETTLEMENT_REQUEST':
        return NotificationType.SETTLEMENT_REQUEST;
      case 'FRIEND_ACCEPTED':
        return NotificationType.FRIEND_ACCEPTED;
      case 'FRIEND_REQUEST':
        return NotificationType.FRIEND_REQUEST;
      default:
        return NotificationType.SETTLEMENT_COMPLETE;
    }
  }

  NotificationItemState _mapState(NotificationItemResponseDto dto) {
    if (!dto.isRead) return NotificationItemState.newState;
    final diff = DateTime.now().difference(dto.createdAt);
    if (diff.inDays >= 7) return NotificationItemState.disabled;
    return NotificationItemState.defaultState;
  }

  String _formatTime(DateTime createdAt) {
    final diff = DateTime.now().difference(createdAt);
    if (diff.inMinutes < 1) return '방금';
    if (diff.inMinutes < 60) return '${diff.inMinutes}분 전';
    if (diff.inHours < 24) return '${diff.inHours}시간 전';
    if (diff.inDays < 2) return '어제';
    return '${diff.inDays}일 전';
  }

  void _onTap(NotificationItemResponseDto dto, NotificationViewModel vm) {
    vm.readNotification(dto.id);
    switch (_mapType(dto.type)) {
      case NotificationType.SETTLEMENT_COMPLETE:
      case NotificationType.SETTLEMENT_REQUEST:
        context.go(AppRoutePath.SETTLEMENT);
        break;
      case NotificationType.FRIEND_ACCEPTED:
      case NotificationType.FRIEND_REQUEST:
        context.go(AppRoutePath.FRIEND);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NotificationViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final list = vm.notificationList?.data;

    return Scaffold(
      backgroundColor: colors.backgroundColors.normal,
      appBar: CommonAppBar(
        type: AppBarType.subIcon,
        centerWidget: Text(
          "알림",
          style: AppTypography.h4Medium
              .copyWith(color: colors.forgroundColors.neutral),
        ),
        leadingWidget: AppGhostIcon(
          onPressed: () => context.pop(),
          type: AppGhostIconType.secondary,
          size: AppGhostIconSize.lg,
          isLoading: false,
          icon: FluentIcons.chevron_left_24_regular,
        ),
      ),
      body: vm.isNotificationLoading
          ? const NotificationScreenSkeleton()
          : list == null || list.isEmpty
          ? SizedBox.expand(
        child: Center(
          child: Text(
            '알림이 없어요',
            style: AppTypography.label1Medium.copyWith(
              color: colors.forgroundColors.neutralSubtler,
            ),
          ),
        ),
      )
          : SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.only(
            top: AppSpacing.s8,
            bottom: AppSpacing.s20,
          ),
          color: colors.backgroundColors.normal,
          child: Column(
            children: list
                .map((dto) => NotificationItem(
              title: dto.message,
              subTitle: dto.type,
              time: _formatTime(dto.createdAt),
              state: _mapState(dto),
              type: _mapType(dto.type),
              onTap: () => _onTap(dto, vm),
            ))
                .toList(),
          ),
        ),
      ),
    );
  }
}