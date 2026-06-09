// core/common_widget/bottom_sheet/basic_info_section.dart
import 'package:cash_log_app/core/common_widget/avatar/app_avatar.dart';
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_custom_fixed_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_date_picker_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/date/app_date_input.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_list_response_dto.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_from_screen/expense_from_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/expense_input_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/widget/category_section.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/widget/friend_select_bottom_sheet_content.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/widget/image_upload_section.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart' hide TextInputType;
import 'package:flutter/services.dart' hide TextInputType;
import 'package:flutter/services.dart' as services;
import 'package:provider/provider.dart';

class BasicInfoSection extends StatefulWidget {

  const BasicInfoSection({super.key});

  @override
  State<BasicInfoSection> createState() => _BasicInfoSectionState();
}

class _BasicInfoSectionState extends State<BasicInfoSection> {
  late ExpenseInputViewModel vm;
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      vm = context.read<ExpenseInputViewModel>();
      vm.addListener(_onViewModelChanged);
    });
  }

  void _onViewModelChanged() {
    final vm = context.read<ExpenseInputViewModel>();
    if (_titleController.text != vm.parsedTitle) {
      _titleController.text = vm.parsedTitle;
    }
    if (_amountController.text != vm.parsedAmount) {
      _amountController.text = vm.parsedAmount;
    }
  }

  @override
  void dispose() {
    vm.removeListener(_onViewModelChanged);
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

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
          // ── 헤더 : isBasicInfoExpanded만 구독 ──
          Selector<ExpenseInputViewModel, bool>(
            selector: (_, vm) => vm.isBasicInfoExpanded,
            builder: (context, isExpanded, _) {
              return Padding(
                padding: const EdgeInsets.only(
                  left: AppSpacing.s16,
                  right: AppSpacing.s16,
                  top: AppSpacing.s16,
                ),
                child: GestureDetector(
                  onTap: () => context.read<ExpenseInputViewModel>().toggleBasicInfo(),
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

          // ── 펼침 내용 ──
          Selector<ExpenseInputViewModel, (bool, ExpenseType?, DateTime?, bool, String, String, FriendListResponseDto?, bool)>(
            selector: (_, vm) => (
            vm.isBasicInfoExpanded,
            vm.expenseType,
            vm.settlementDueDate,
            vm.isOcrLoading,
            vm.titleLabel,
            vm.titleHint,
            vm.friendList,
            vm.isParseExpenseLoading,
            ),
            builder: (context, data, _) {
              final vm = context.read<ExpenseInputViewModel>();
              final (isExpanded, expenseType, settlementDueDate, isOcrLoading, titleLabel, titleHint, friendList, isParseExpenseLoading) = data;
              final friends = friendList?.data ?? [];

              return AnimatedSize(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: isExpanded
                        ? [
                      SizedBox(height: AppSpacing.s12),
                      const ImageUploadSection(),
                      SizedBox(height: AppSpacing.s12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
                        child: AppButton(
                          onPressed: (isOcrLoading || isParseExpenseLoading) ? null : () {
                            context.read<ExpenseInputViewModel>().parse();
                          },
                          type: AppButtonType.secondary,
                          size: ButtonSize.md,
                          isFullWidth: true,
                          isLoading: isOcrLoading || isParseExpenseLoading,
                          label: '변환',
                        ),
                      ),
                      SizedBox(height: AppSpacing.s12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14),
                        child: AppTextInput(
                          controller: _titleController,
                          label: Text(
                            titleLabel,
                            style: AppTypography.label2Medium.copyWith(
                              color: colors.forgroundColors.neutralSubtle,
                            ),
                          ),
                          onChanged: vm.onTitleChanged,
                          readOnly: false,
                          hint: titleHint,
                          enabled: true,
                          isInCard: true,
                        ),
                      ),
                      SizedBox(height: AppSpacing.s12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14),
                        child: AppTextInput(
                          controller: _amountController,
                          label: Text(
                            '결재 금액',
                            style: AppTypography.label2Medium.copyWith(
                              color: colors.forgroundColors.neutralSubtle,
                            ),
                          ),
                          isInCard : true,
                          onChanged: vm.onAmountChanged,
                          readOnly: false,
                          hint: '0',
                          enabled: true,
                          keyboardType: services.TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          suffixWidget: Text(
                            '원',
                            style: AppTypography.label1Regular.copyWith(
                              color: colors.forgroundColors.neutralSubtler,
                            ),
                          ),
                        ),
                      ),
                      if (expenseType == ExpenseType.settlement) ...[
                        SizedBox(height: AppSpacing.s12),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14),
                          child: AppDateInput(
                            label: Text(
                              '정산 마감일',
                              style: AppTypography.label2Medium.copyWith(
                                color: colors.forgroundColors.neutralSubtle,
                              ),
                            ),
                            hint: '정산 마감일 선택',
                            value: settlementDueDate,
                            isInCard: true,
                            onTap: () {
                              AppDatePickerBottomSheet.show(
                                context: context,
                                title: '정산 마감일',
                                buttonLabel: '확인',
                                initialDate: settlementDueDate,
                                multiSelect: false,
                                onSingleConfirm: (date) =>
                                    context.read<ExpenseInputViewModel>().setSettlementDueDate(date),
                              ).then((_) {
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  FocusScope.of(context).unfocus();
                                });
                              });
                            },
                          ),
                        ),
                      ],
                      SizedBox(height: AppSpacing.s12),
                      const CategorySection(),
                      if (expenseType == ExpenseType.settlement) ...[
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
                        Selector<ExpenseInputViewModel, Set<String>>(
                          selector: (_, vm) => vm.selectedFriendUuids,
                          builder: (context, selectedUuids, _) {
                            final selectedFriends = context.read<ExpenseInputViewModel>().selectedFriends;
                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(left: AppSpacing.s16),
                                    child: AppAvatar(
                                      type: AppAvatarType.add,
                                      size: AppAvatarSize.md,
                                      onPressed: () {
                                        final vm = context.read<ExpenseInputViewModel>();
                                        final scrollController = ScrollController();
                                        FocusScope.of(context).unfocus();
                                        vm.initTempFriendSelection();
                                        AppCustomFixedBottomSheet.show(
                                          context: context,
                                          title: '친구 선택',
                                          buttonLabel: '선택',
                                          isDismissible: false,
                                          enableDrag: false,
                                          scrollController: scrollController,
                                          onPressed: () {
                                            vm.confirmFriendSelection();
                                            Navigator.pop(context);
                                          },
                                          child: ChangeNotifierProvider.value(
                                            value: vm,
                                            child: FriendSelectBottomSheetContent(
                                              scrollController: scrollController,
                                            ),
                                          ),
                                        ).then((_) {
                                          vm.resetFriendList();
                                          scrollController.dispose();
                                          primaryFocus?.unfocus();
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
                                            showDeleteButton: true,
                                            imageUrl: friend.user.profileImage,
                                            onDelete: () => context
                                                .read<ExpenseInputViewModel>()
                                                .removeSelectedFriend(friend.user.uuid),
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
                      ],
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