import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/drop_down_menu/app_drop_down_menu.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/select_box/app_ghost_select_box.dart';
import 'package:cash_log_app/core/common_widget/tap/app_item_chip_tab.dart';
import 'package:cash_log_app/core/navigation/TabReselectNotifier.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_from_screen/expense_from_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_screen/settlement_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/widget/settlement_list.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SettlementScreen extends StatefulWidget {
  const SettlementScreen({super.key});

  @override
  State<SettlementScreen> createState() => _SettlementScreenState();
}

class _SettlementScreenState extends State<SettlementScreen> {
  late TabReselectNotifier _tabReselectNotifier;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SettlementViewModel>().addListener(_onViewModelChanged);
      _tabReselectNotifier = context.read<TabReselectNotifier>();
      _tabReselectNotifier.addListener(_onTabReselected);
    });
  }

  void _onTabReselected() async {
    if (_tabReselectNotifier.reselectedIndex == 1) {
      context.read<SettlementViewModel>().fetch();
    }
  }

  void _onViewModelChanged() {
    final vm = context.read<SettlementViewModel>();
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

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettlementViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
      backgroundColor: colors.backgroundColors.neutral,
      appBar: CommonAppBar(
        backgroundColor: colors.backgroundColors.neutral,
        type: AppBarType.textTab,
        tabLabels: ['내 정산', '보낼 정산'],
        tabBadges: [false, vm.hasUnreadParticipated],
        selectedTabIndex: vm.selectedTabIndex,
        onTabChanged: (index) => vm.changeTab(index),
        trailingWidgets: [
          AppGhostIcon(
            onPressed: () async {
              if (context.mounted) {
                context.push(AppRoutePath.SETTLEMENT_SEARCH, extra: vm.allItems);
              }
            },
            type: AppGhostIconType.secondary,
            size: AppGhostIconSize.lg,
            isLoading: false,
            icon: FluentIcons.search_24_regular,
          ),
          AppGhostIcon(
            onPressed: () {
              context.push(
                AppRoutePath.EXPENSE_INPUT,
                extra: ExpenseType.settlement,
              );
            },
            type: AppGhostIconType.secondary,
            size: AppGhostIconSize.lg,
            isLoading: false,
            icon: FluentIcons.add_24_regular,
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              // ── 고정 영역 ──
              Padding(
                padding: const EdgeInsets.only(
                  left: AppSpacing.s20,
                  right: AppSpacing.s20,
                  top: AppSpacing.s8,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        AppItemChipTab(
                          label: '전체',
                          state: vm.selectedChipIndex == 0
                              ? AppItemChipTabState.selected
                              : AppItemChipTabState.default_,
                          onPressed: () => vm.selectChip(0),
                        ),
                        SizedBox(width: AppSpacing.s6),
                        AppItemChipTab(
                          label: '정산대기',
                          state: vm.selectedChipIndex == 1
                              ? AppItemChipTabState.selected
                              : AppItemChipTabState.default_,
                          onPressed: () => vm.selectChip(1),
                        ),
                        SizedBox(width: AppSpacing.s6),
                        AppItemChipTab(
                          label: '정산완료',
                          state: vm.selectedChipIndex == 2
                              ? AppItemChipTabState.selected
                              : AppItemChipTabState.default_,
                          onPressed: () => vm.selectChip(2),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.s12),
                    Row(
                      children: [
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '총 정산 ',
                                style: AppTypography.b2Medium.copyWith(
                                  color: colors.forgroundColors.neutralSubtle,
                                ),
                              ),
                              TextSpan(
                                text: '${vm.currentList.length}',
                                style: AppTypography.b2Medium.copyWith(
                                  color: colors.forgroundColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        AppGhostSelectBox(
                          label: vm.selectedSortType.label,
                          isOpen: vm.isSortFilterOpen,
                          onPressed: () => vm.toggleSortFilter(),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.s6),
                  ],
                ),
              ),

              // ── 스크롤 영역 ──
              const Expanded(
                child: SettlementList(),
              ),
            ],
          ),

          // 드롭다운 — body 최상단 레이어
          if (vm.isSortFilterOpen)
            Positioned(
              top: AppSpacing.s8 + 32 + AppSpacing.s12 + 32 + AppSpacing.s6,
              right: AppSpacing.s20,
              child: AppDropdownMenu<SettlementSortType>(
                selectedValue: vm.selectedSortType,
                items: const [
                  AppDropdownItem(value: SettlementSortType.name, label: '이름순'),
                  AppDropdownItem(value: SettlementSortType.dueDate, label: '마감일순'),
                  AppDropdownItem(value: SettlementSortType.createAt, label: '최신순'),
                  AppDropdownItem(value: SettlementSortType.amount, label: '금액순'),
                ],
                onSelected: (value) => vm.selectSortType(value),
              ),
            ),
        ],
      ),
    );
  }
}