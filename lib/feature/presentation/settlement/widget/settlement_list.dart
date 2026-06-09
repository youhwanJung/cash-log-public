import 'package:cash_log_app/core/common_widget/bottom_sheet/app_menu_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/menu_list_item/app_menu_list_item.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_screen/settlement_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_screen/skeleton/settlement_list_skeleton.dart';
import 'package:cash_log_app/feature/presentation/settlement/widget/settlement_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SettlementList extends StatefulWidget {
  const SettlementList({super.key});

  @override
  State<SettlementList> createState() => _SettlementListState();
}

class _SettlementListState extends State<SettlementList> with WidgetsBindingObserver {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  String _emptyText(bool isMyTab, int chipIndex) {
    if (isMyTab) {
      switch (chipIndex) {
        case 1: return '정산 대기 중인 내역이 없어요';
        case 2: return '완료된 정산이 없어요';
        default: return '내 정산이 없어요';
      }
    } else {
      switch (chipIndex) {
        case 1: return '보낼 정산 대기 중인 내역이 없어요';
        case 2: return '완료된 보낼 정산이 없어요';
        default: return '보낼 정산이 없어요';
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      final vm = context.read<SettlementViewModel>();
      final pendingId = vm.pendingSettlementId;
      if (vm.consumeDidLaunchExternal() && pendingId != null) {
        final rootContext = Navigator.of(context, rootNavigator: true).context;
        AppConfirmBottomSheet.show(
            context: rootContext,
            type: AppConfirmBottomSheetType.confirm,
            title: "정산 금액 전송",
            message: "정산 금액을 성공적으로 전송하셨나요?\n전송 완료 후 ‘확인’을 누르면 정산 요청이 정산자에게 전달됩니다.",
            onConfirm: () async {
              final result = await vm.settlementConfirm(pendingId);
              vm.clearPendingSettlementId();
              if (result && mounted) {
                context.pop();
              }
            },
          onCancel: () {
            vm.clearPendingSettlementId();
          }
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettlementViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final items = vm.currentList;
    final isMyTab = vm.selectedTabIndex == 0;

    if (vm.isLoading) {
      return const SettlementListSkeleton();
    }

    if (items.isEmpty) {
      return Center(
        child: Text(
          _emptyText(isMyTab, vm.selectedChipIndex),
          style: AppTypography.b3Regular.copyWith(
              color: colors.forgroundColors.neutralSubtlest
          ),
        ),
      );
    }

    return NotificationListener<ScrollNotification>(
      onNotification: (scroll) {
        if (scroll.metrics.pixels >= scroll.metrics.maxScrollExtent - 200) {
          if (isMyTab) {
            vm.getCreatedSettlements(isLoadMore: true);
          } else {
            vm.getParticipatedSettlements(isLoadMore: true);
          }
        }
        return false;
      },
      child: ListView.separated(
        padding: const EdgeInsets.only(
          left: AppSpacing.s20,
          right: AppSpacing.s20,
          bottom: AppSpacing.s20,
        ),
        itemCount: items.length + (vm.isCreatedPagingLoading || vm.isParticipatedPagingLoading ? 1 : 0),
        separatorBuilder: (_, __) => SizedBox(height: AppSpacing.s8),
        itemBuilder: (context, i) {
          if (i == items.length) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.s16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          return SettlementCard(
            isSettlementConfirmLoading: vm.isSettlementConfirmLoading,
            myUuid: vm.userInfo?.uuid,
            item: items[i],
            onTap: () async {
              final result = await vm.getSettlementDetail(items[i].settlementId);
              if (result && context.mounted) {
                await context.push(AppRoutePath.SETTLEMENT_DETAIL, extra: vm.settlementDetail);
              }
              if (context.mounted) {
                await vm.fetch();
              }
            },
            onSendPressed: !isMyTab && items[i].settlementStatus != 'COMPLETED' ? () async {
              vm.setPendingSettlementId(items[i].settlementId); // 추가
              AppMenuBottomSheet.show(
                context: context,
                title: '이미지 업로드',
                items: [
                  AppMenuListItem(
                    label: '카카오페이 바로가기',
                    leadingSvg: 'assets/svg/logo_kakaotalk.svg',
                    showTrailing: true,
                  ),
                  AppMenuListItem(
                    label: '토스 바로가기',
                    leadingPng: 'assets/png/Toss_Symbol_Primary.png',
                    showTrailing: true,
                  ),
                ],
                onItemTap: (item) async {
                  Navigator.pop(context);
                  if (item == '카카오페이 바로가기') {
                    await vm.useKakaoSettlementService();
                  } else if (item == '토스 바로가기') {
                    await vm.useTossSettlementService();
                  }
                },
              ).then((_) {
                FocusManager.instance.primaryFocus?.unfocus();
              });
            } : null,
          );
        },
      ),
    );
  }
}