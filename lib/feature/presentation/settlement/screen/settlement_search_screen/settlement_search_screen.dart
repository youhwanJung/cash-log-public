import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_ghost_button.dart';
import 'package:cash_log_app/core/common_widget/chip/app_chip.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_screen/skeleton/settlement_list_skeleton.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_search_screen/settlement_search_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/widget/settlement_card.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart' hide TextInputType;
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SettlementSearchScreen extends StatefulWidget {
  const SettlementSearchScreen({super.key});

  @override
  State<SettlementSearchScreen> createState() => _SettlementSearchScreenState();
}

class _SettlementSearchScreenState extends State<SettlementSearchScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SettlementSearchViewModel>().addListener(_onViewModelChanged);
      final vm = context.read<SettlementSearchViewModel>();
      vm.roadSavedKeyword();
    });
  }

  void _onViewModelChanged() {
    final vm = context.read<SettlementSearchViewModel>();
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
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettlementSearchViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
      backgroundColor: colors.backgroundColors.normal,
      appBar: CommonAppBar(
        type: AppBarType.subIcon,
        centerWidget: Text(
          "검색",
          style: AppTypography.h4Medium
              .copyWith(color: colors.forgroundColors.neutral),
        ),
        leadingWidget: AppGhostIcon(
          onPressed: () {
            _searchController.clear();
            vm.clearSearch();
            context.pop();
          },
          type: AppGhostIconType.secondary,
          size: AppGhostIconSize.lg,
          isLoading: false,
          icon: FluentIcons.chevron_left_24_regular,
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.opaque,
        child: Container(
          color: colors.backgroundColors.normal,
          width: double.infinity,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: AppSpacing.s8,
                  left: AppSpacing.s18,
                  right: AppSpacing.s18,
                ),
                child: AppTextInput(
                  controller: _searchController,
                  type: TextInputType.search,
                  hint: '검색어 입력',
                  onChanged: vm.onSearchChanged,
                  onSubmitted: (value) {
                    vm.addKeyword(value);
                  },
                ),
              ),
              SizedBox(height: AppSpacing.s20),
              if (vm.searchQuery.isEmpty) ...[
                // 1. 검색 전 - 최근 검색어
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
                  child: Row(
                    children: [
                      Text(
                        "최근 검색어",
                        style: AppTypography.b2Medium.copyWith(
                            color: colors.forgroundColors.neutralSubtle),
                      ),
                      Spacer(),
                      AppGhostButton(
                        type: AppGhostButtonType.secondary,
                        size: AppGhostButtonSize.sm,
                        label: '전체삭제',
                        onPressed: vm.clearAllKeywords,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.s4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s20),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Wrap(
                      spacing: AppSpacing.s8,
                      runSpacing: AppSpacing.s8,
                      children: vm.recentKeywords.asMap().entries.map((entry) {
                        return AppChip(
                          variant: AppChipVariant.input,
                          label: entry.value.keyword,
                          onDelete: () => vm.removeKeyword(entry.key),
                          onPressed: () {
                            final keyword = entry.value.keyword;
                            _searchController.text = keyword;
                            vm.onSearchChanged(keyword);
                            vm.addKeyword(keyword);
                          },
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ] else if (vm.isLoading) ...[
                // 2. 검색 중 + 결과 없음
                Expanded(
                  child: SettlementListSkeleton(),
                ),
              ] else if (vm.allItems.isEmpty) ...[
                // 3. 검색 완료 + 결과 없음
                Padding(
                  padding: const EdgeInsets.only(
                    top: AppSpacing.s8,
                    left: AppSpacing.s20,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '검색 결과가 없습니다.',
                      style: AppTypography.b2Medium.copyWith(
                          color: colors.forgroundColors.neutralSubtle),
                    ),
                  ),
                ),
              ] else ...[
                // 4. 검색 완료 + 결과 있음
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.only(
                      left: AppSpacing.s20,
                      right: AppSpacing.s20,
                      bottom: AppSpacing.s20,
                    ),
                    itemCount: vm.allItems.length,
                    separatorBuilder: (_, __) => SizedBox(height: AppSpacing.s8),
                    itemBuilder: (context, i) {
                      final item = vm.allItems[i];
                      return SettlementCard(
                        item: item,
                        onTap: () async {
                          final result = await vm.getSettlementDetail(item.settlementId);
                          if (result && context.mounted) {
                            await context.push(AppRoutePath.SETTLEMENT_DETAIL, extra: vm.settlementDetail);
                          }
                        },
                        onSendPressed: null,
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}