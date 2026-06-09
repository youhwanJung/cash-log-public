import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_ghost_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_detail_screen/settlement_detail_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_detail_screen/widget/settlement_detail_header.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_detail_screen/widget/settlement_detail_images.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_detail_screen/widget/settlement_detail_participants.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_detail_screen/widget/settlement_receipt.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SettlementDetailScreen extends StatefulWidget {
  const SettlementDetailScreen({super.key});

  @override
  State<SettlementDetailScreen> createState() => _SettlementDetailScreenState();
}

class _SettlementDetailScreenState extends State<SettlementDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() => setState(() {}));
    context.read<SettlementDetailViewModel>().addListener(_onViewModelChanged);
  }

  void _onViewModelChanged() {
    final vm = context.read<SettlementDetailViewModel>();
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
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettlementDetailViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final settlement = vm.settlementDetail;
    final isOwner = vm.userInfo?.uuid == vm.settlementDetail?.payerUserId;

    if (settlement == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    return Scaffold(
      backgroundColor: colors.backgroundColors.normal,
      appBar: CommonAppBar(
        type: AppBarType.subIcon,
        leadingWidget: AppGhostIcon(
          onPressed: () => context.pop(),
          type: AppGhostIconType.secondary,
          size: AppGhostIconSize.lg,
          isLoading: false,
          icon: FluentIcons.chevron_left_24_regular,
        ),
        trailingWidgets: [
          Row(
            children: [
              if (vm.userInfo?.uuid == vm.settlementDetail?.payerUserId)
                AppGhostButton(
                  type: AppGhostButtonType.primary,
                  size: AppGhostButtonSize.lg,
                  label: '수정',
                  onPressed: () async {
                    await context.push(
                      AppRoutePath.SETTLEMENT_EDIT,
                      extra: vm.settlementDetail,
                    );
                    if (context.mounted) {
                      context.read<SettlementDetailViewModel>().resetFriendSelectionFromDetail();
                    }
                  },
                ),
              SizedBox(width: AppSpacing.s6),
            ],
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: AppSpacing.s20,
                      right: AppSpacing.s20,
                      top: AppSpacing.s8,
                      bottom: AppSpacing.s12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SettlementDetailHeader(
                            settlement: settlement,
                            myUuid: vm.userInfo?.uuid,
                        ),
                        SizedBox(height: AppSpacing.s16),
                        SettlementDetailReceipt(
                          settlement: settlement,
                          isExpanded: vm.isExpanded,
                          onToggleExpanded: vm.toggleExpanded,
                        ),
                        SizedBox(height: AppSpacing.s8),
                        SettlementDetailImages(
                          images: settlement.settlementImages ?? [],
                        ),
                      ],
                    ),
                  ),
                  TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s20),
                    labelPadding: const EdgeInsets.only(left: AppSpacing.s6, right: AppSpacing.s14),
                    overlayColor: WidgetStateProperty.all(Colors.transparent),
                    tabAlignment: TabAlignment.start,
                    indicatorColor: colors.borderColors.neutralStronger,
                    indicatorWeight: 1,
                    labelStyle: AppTypography.label1Bold.copyWith(color: colors.forgroundColors.neutral),
                    dividerHeight: 1,
                    dividerColor: colors.borderColors.neutral,
                    unselectedLabelStyle: AppTypography.label1Medium.copyWith(color: colors.forgroundColors.neutralSubtle),
                    onTap: (index) {
                      if (vm.isAllSettled && index == 1) _tabController.animateTo(0);
                    },
                    tabs: List.generate(2, (index) {
                      final isDisabled = vm.isAllSettled && index == 1;
                      final isSelected = _tabController.index == index;
                      return IgnorePointer(
                        ignoring: isDisabled,
                        child: Opacity(
                          opacity: isDisabled ? 0.4 : 1.0,
                          child: Tab(
                            height: 42,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Padding(
                                padding: const EdgeInsets.only(top: AppSpacing.s8, bottom: AppSpacing.s12),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      vm.tabLabels[index],
                                      style: isDisabled
                                          ? AppTypography.label1Medium.copyWith(
                                          color: colors.forgroundColors.neutralSubtlest
                                      )
                                          : isSelected
                                          ? AppTypography.label1Bold.copyWith(
                                        color: colors.forgroundColors.neutral,
                                      )
                                          : AppTypography.label1Medium.copyWith(
                                        color: colors.forgroundColors.neutralSubtlest,
                                      ),
                                    ),
                                    SizedBox(width: AppSpacing.s4),
                                    Text(
                                      '${vm.tabCounts[index]}',
                                      style: isDisabled
                                          ? AppTypography.label1Medium.copyWith(
                                        color: colors.forgroundColors.neutralSubtlest
                                      )
                                          : isSelected
                                          ? AppTypography.label1Bold.copyWith(
                                        color: colors.forgroundColors.primary,
                                      )
                                          : AppTypography.label1Medium.copyWith(
                                        color: colors.forgroundColors.neutralSubtlest,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: AppSpacing.s8,
                      right: AppSpacing.s20,
                      left: AppSpacing.s20,
                      bottom: AppSpacing.s20,
                    ),
                    child: SettlementDetailParticipants(
                      vm: vm,
                      participants: vm.participantsWithoutMe,
                      tabIndex: _tabController.index,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

}