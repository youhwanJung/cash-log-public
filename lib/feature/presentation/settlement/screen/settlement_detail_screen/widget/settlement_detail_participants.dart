import 'package:cash_log_app/core/common_widget/avatar/app_avatar_with_lavel.dart';
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_custom_fixed_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/participant_response_dto.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_detail_screen/settlement_detail_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/widget/friend_select_bottom_sheet_content.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SettlementDetailParticipants extends StatelessWidget {
  final SettlementDetailViewModel vm;
  final List<ParticipantResponseDto> participants;
  final int tabIndex;

  const SettlementDetailParticipants({
    super.key,
    required this.participants,
    required this.tabIndex,
    required this.vm,
  });

  String _formatAmount(int amount) {
    return '${amount.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]},',
    )}원';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    final isOwner =
        vm.userInfo?.uuid == vm.settlementDetail?.payerUserId;

    final unpaid = participants
        .where((p) => p.paymentStatus.trim().toUpperCase() == 'UNPAID')
        .toList();

    final paid = participants
        .where((p) => p.paymentStatus.trim().toUpperCase() == 'PAID')
        .toList();

    List<ParticipantResponseDto> current;

    if (unpaid.isEmpty) {
      current = paid;
    } else {
      current = (tabIndex == 0) ? unpaid : paid;
    }

    return Column(
      children: [
        ...current.map((participant) {
          final isPaid =
              participant.paymentStatus.trim().toUpperCase() == 'PAID';

          return AppAvatarWithLabel(
            imageUrl: participant.userProfileImageUrl,
            label: participant.userName,
            subText: _formatAmount(participant.owedAmount),
            suffixWidget: (isOwner && !isPaid)
                ? AppButton(
              type: AppButtonType.tertiary,
              size: ButtonSize.sm,
              label: '완료 처리',
              onPressed: () async {
                final rootContext = Navigator.of(context, rootNavigator: true).context;
                AppConfirmBottomSheet.show(
                    context: rootContext,
                    type: AppConfirmBottomSheetType.confirm,
                    title: "완료 처리",
                    message: "${participant.userName}님의 정산을 완료 처리하면 되돌릴 수 없습니다.\n정말 완료 처리하시겠습니까?",
                    onConfirm: () {
                      vm.updateParticipantStatus(participant.participantId, true);
                    }
                );
              },
            )
                : null,
          );
        }),

        if (isOwner && vm.settlementDetail?.settlementStatus != "COMPLETED" && tabIndex == 0 && paid.isEmpty) ...[
          SizedBox(height: AppSpacing.s12),
          SafeArea(
            child: AppButton(
              type: AppButtonType.tertiary,
              prefixIcon: FluentIcons.add_24_regular,
              size: ButtonSize.lg,
              isFullWidth: true,
              label: '친구 추가',
              onPressed: () {
                final scrollController = ScrollController();
                final vm = context.read<SettlementDetailViewModel>();
                vm.initTempFriendSelection(); // ← builder 밖으로 이동 (build마다 호출 방지)
                AppCustomFixedBottomSheet.show(
                    context: context,
                    scrollController: scrollController,
                    title: '친구 선택',
                    buttonLabel: '선택',
                    onPressed: () async {
                      vm.confirmFriendSelection();
                      final success = await vm.createModifySettlement();
                      if (success && vm.initModifySettlement != null) {
                        Navigator.pop(context);
                        await context.push(
                          AppRoutePath.SETTLEMENT_MODIFY_CONFIRM,
                          extra: vm.initModifySettlement,
                        );
                        await vm.resetFriendSelectionFromDetail();
                      }
                    },
                    child: ChangeNotifierProvider.value(
                      value: vm,
                      child: Selector<SettlementDetailViewModel, (Set<String>, List<FriendResponseDto>, List<FriendResponseDto>, bool, bool)>(
                        selector: (_, vm) => (
                        vm.tempSelectedFriendUuids,
                        vm.friendList?.data ?? [],
                        vm.tempSelectedFriends,
                        vm.isFriendPagingLoading,
                        vm.isSearchLoading,

                        ),
                        builder: (context, data, _) {
                          final (selectedUuids, friends, tempSelectedFriends, isPagingLoading, isSearchLoading) = data;
                          final vm = context.read<SettlementDetailViewModel>();
                          return FriendSelectBottomSheetContent(
                            scrollController: scrollController,
                            friendList: vm.friendList?.data ?? [],
                            selectedUuids: selectedUuids,
                            isPagingLoading: isPagingLoading,
                            onToggle: vm.toggleTempFriendSelection,
                            isSearchLoading:isSearchLoading,
                            tempSelectedFriends: tempSelectedFriends,
                            onLoadMore: () => vm.getFriendList(isLoadMore: true),
                            onSearchChanged: (v) {vm.onSearchChanged(v);},
                          );
                        },
                      ),
                    )
                ).then((_) {
                  vm.resetFriendList();
                  scrollController.dispose();
                  primaryFocus?.unfocus();
                });
              },
            ),
          ),
        ],
      ],
    );
  }
}