// core/common_widget/bottom_sheet/basic_info_section.dart
import 'package:cash_log_app/core/common_widget/avatar/app_avatar.dart';
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_custom_fixed_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_from_screen/expense_from_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_edit_screen/settlement_edit_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/widget/category_section.dart';
import 'package:cash_log_app/feature/presentation/settlement/widget/friend_select_bottom_sheet_content.dart';
import 'package:cash_log_app/feature/presentation/settlement/widget/image_upload_section.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart' hide TextInputType;
import 'package:flutter/services.dart' hide TextInputType;
import 'package:flutter/services.dart' as services;
import 'package:provider/provider.dart';

class BasicInfoSection extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController amountController;
  final VoidCallback? onParseComplete;
  final VoidCallback? onChanged;

  const BasicInfoSection({
    super.key,
    required this.titleController,
    required this.amountController,
    this.onParseComplete,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Container(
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
          Selector<SettlementEditViewModel, bool>(
            selector: (_, vm) => vm.isBasicInfoExpanded,
            builder: (context, isExpanded, _) {
              return Padding(
                padding: const EdgeInsets.only(
                  left: AppSpacing.s16,
                  right: AppSpacing.s16,
                  top: AppSpacing.s16,
                ),
                child: GestureDetector(
                  onTap: () => context.read<SettlementEditViewModel>().toggleBasicInfo(),
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    children: [
                      Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          color: colors.surfaceColors.primarySubtle,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            "1",
                            style: AppTypography.c3Medium.copyWith(
                              color: colors.forgroundColors.primary,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: AppSpacing.s6),
                      Text(
                        "기본 정보",
                        style: AppTypography.b1Medium.copyWith(
                          color: colors.forgroundColors.neutral,
                        ),
                      ),
                      const Spacer(),
                      AnimatedRotation(
                        turns: isExpanded ? 0 : 0.5,
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          FluentIcons.chevron_up_24_regular,
                          size: AppIconSize.icon16,
                          color: colors.forgroundColors.neutralSubtler,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Selector<SettlementEditViewModel, (bool, ExpenseType?, DateTime?, bool, bool, bool)>(
            selector: (_, vm) => (
            vm.isBasicInfoExpanded,
            vm.expenseType,
            vm.settlementDueDate,
            vm.isOcrLoading,
            vm.hasSettledMembers,
            vm.isParseExpenseLoading,
            ),
            builder: (context, data, _) {
              final (isExpanded, expenseType, settlementDueDate, isOcrLoading, hasSettledMembers, isParseExpenseLoading) = data;
              return AnimatedSize(
                duration: const Duration(milliseconds: 200),
                clipBehavior: Clip.hardEdge,
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: isExpanded
                        ? [
                      SizedBox(height: AppSpacing.s12),
                      const ImageUploadSection(),
                      if (!hasSettledMembers) ...[
                        SizedBox(height: AppSpacing.s12),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
                          child: AppButton(
                            onPressed: (isOcrLoading || isParseExpenseLoading) ? null : () async {
                              final success = await context.read<SettlementEditViewModel>().parse();
                              if (success) onParseComplete?.call();
                            },
                            type: AppButtonType.secondary,
                            size: ButtonSize.md,
                            isFullWidth: true,
                            isLoading: isOcrLoading || isParseExpenseLoading,
                            label: '변환',
                          ),
                        ),
                      ],
                      SizedBox(height: AppSpacing.s12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14),
                        child: AppTextInput(
                          isInCard: true,
                          label: Text(
                            '정산명',
                            style: AppTypography.label2Medium.copyWith(
                              color: colors.forgroundColors.neutralSubtle,
                            ),
                          ),
                          onChanged: (_) => onChanged?.call(),
                          controller: titleController,
                          readOnly: false,
                          hint: '정산명 입력',
                          enabled: true,
                        ),
                      ),
                      SizedBox(height: AppSpacing.s12),
                      Selector<SettlementEditViewModel, bool>(
                        selector: (_, vm) => vm.hasSettledMembers,
                        builder: (context, hasSettled, _) {
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14),
                            child: AppTextInput(
                              isInCard: true,
                              label: Text(
                                '결재 금액',
                                style: AppTypography.label2Medium.copyWith(
                                  color: colors.forgroundColors.neutralSubtle,
                                ),
                              ),
                              onChanged: (_) => onChanged?.call(),
                              controller: amountController,
                              readOnly: hasSettled,
                              hint: '0',
                              enabled: !hasSettled,
                              keyboardType: services.TextInputType.number,
                              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                              suffixWidget: Text(
                                '원',
                                style: AppTypography.label1Regular.copyWith(
                                  color: colors.forgroundColors.neutralSubtler,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: AppSpacing.s12),
                      const CategorySection(),
                      SizedBox(height: AppSpacing.s12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
                        child: Text(
                          "친구",
                          style: AppTypography.label2Medium.copyWith(
                            color: colors.forgroundColors.neutralSubtle,
                          ),
                        ),
                      ),
                      SizedBox(height: AppSpacing.s6),
                      Selector<SettlementEditViewModel, (Set<String>, bool)>(
                        selector: (_, vm) => (vm.selectedFriendUuids, vm.hasSettledMembers),
                        builder: (context, data, _) {
                          final (selectedUuids, hasSettled) = data;
                          final vm = context.read<SettlementEditViewModel>();
                          final selectedFriends = vm.selectedFriends;

                          return SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (!hasSettled)
                                  Padding(
                                    padding: EdgeInsets.only(left: AppSpacing.s16),
                                    child: AppAvatar(
                                      type: AppAvatarType.add,
                                      size: AppAvatarSize.md,
                                      onPressed: () {
                                        final scrollController = ScrollController();
                                        FocusManager.instance.primaryFocus?.unfocus();
                                        vm.initTempFriendSelection();
                                        AppCustomFixedBottomSheet.show(
                                          context: context,
                                          scrollController: scrollController,
                                          title: '친구 선택',
                                          buttonLabel: '선택',
                                          onPressed: () {
                                            vm.confirmFriendSelection();
                                            Navigator.pop(context);
                                          },
                                          child: ChangeNotifierProvider.value(
                                            value: vm,
                                            child: Selector<SettlementEditViewModel, (Set<String>, List, bool)>(
                                              selector: (_, vm) => (
                                                vm.tempSelectedFriendUuids,
                                                vm.friendList?.data ?? [],
                                                vm.isFriendPagingLoading,
                                              ),
                                              builder: (context, data, _) {
                                                final (selectedUuids, friendList, isPagingLoading) = data;
                                                return FriendSelectBottomSheetContent(
                                                  scrollController: scrollController,
                                                  friendList: vm.friendList?.data ?? [],
                                                  selectedUuids: selectedUuids,
                                                  isPagingLoading: isPagingLoading,
                                                  onToggle: vm.toggleTempFriendSelection,
                                                  onLoadMore: () => vm.getFriendList(isLoadMore: true),
                                                  onSearchChanged: (v) {
                                                    vm.onSearchChanged(v);
                                                  },
                                                  isSearchLoading: vm.isSearchLoading,
                                                  tempSelectedFriends: vm.tempSelectedFriends,
                                                );
                                              },
                                            ),
                                          ),
                                        ).then((_) {
                                          vm.resetFriendList();
                                          scrollController.dispose();
                                          FocusManager.instance.primaryFocus?.unfocus();
                                        });
                                      },
                                    ),
                                  ),
                                ...selectedFriends.map((friend) {
                                  return Padding(
                                    padding: EdgeInsets.only(
                                      left: AppSpacing.s12,
                                      bottom: AppSpacing.s8,
                                    ),
                                    child: Column(
                                      children: [
                                        AppAvatar(
                                          type: AppAvatarType.placeholder,
                                          size: AppAvatarSize.md,
                                          showDeleteButton: !hasSettled,
                                          imageUrl: friend.user.profileImage,
                                          onDelete: () => vm.removeSelectedFriend(friend.user.uuid),
                                        ),
                                        SizedBox(height: AppSpacing.s4),
                                        Text(
                                          friend.user.nickname,
                                          style: AppTypography.b3Regular.copyWith(
                                            color: colors.forgroundColors.neutral,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                              ],
                            ),
                          );
                        },
                      ),
                    ]
                        : [],
                  ),
                ),
              );
            },
          ),
          SizedBox(height: AppSpacing.s16),
        ],
      ),
    );
  }
}