import 'package:cash_log_app/core/common_widget/amount_input/amount_input.dart';
import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/avatar/app_avatar_with_lavel.dart';
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_menu_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/button/app_ghost_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/menu_list_item/app_menu_list_item.dart';
import 'package:cash_log_app/core/common_widget/title/app_page_title.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/enum/payment_status_enum.dart';
import 'package:cash_log_app/feature/domain/model/modify_settlement.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_modify_confirm_screen/settlement_modify_confirm_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SettlementModifyConfirmScreen extends StatefulWidget {
  const SettlementModifyConfirmScreen({super.key});

  @override
  State<SettlementModifyConfirmScreen> createState() => _SettlementModifyConfirmScreenState();
}

class _SettlementModifyConfirmScreenState extends State<SettlementModifyConfirmScreen> with WidgetsBindingObserver {

  final ScrollController _scrollController = ScrollController();


  void _onViewModelChanged() {
    final vm = context.read<SettlementModifyConfirmViewModel>();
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
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      final vm = context.read<SettlementModifyConfirmViewModel>();
      if (vm.consumeDidLaunchExternal()) {
        final rootContext = Navigator.of(context, rootNavigator: true).context;
        AppConfirmBottomSheet.show(
          context: rootContext,
          type: AppConfirmBottomSheetType.confirm,
          title: "정산 요청 수정",
          message: "정산을 성공적으로 재생성하셨나요??\n정산 재생성 후 ‘확인’을 누르면 정산 요청이 재생성됩니다.",
          onConfirm: () async {
            await _handleUpdate();
          },
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SettlementModifyConfirmViewModel>().addListener(_onViewModelChanged);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scrollController.dispose();
    super.dispose();
  }

  void _onToggleExpanded(SettlementModifyConfirmViewModel vm) {
    vm.toggleExpanded();
    if (!vm.isExpanded) return;
    Future.delayed(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettlementModifyConfirmViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
        backgroundColor: colors.backgroundColors.neutral,
        appBar: CommonAppBar(
          backgroundColor: colors.backgroundColors.neutral,
          type: AppBarType.subIcon,
          leadingWidget: AppGhostIcon(
            onPressed: () => context.pop(),
            type: AppGhostIconType.secondary,
            size: AppGhostIconSize.lg,
            isLoading: false,
            icon: FluentIcons.chevron_left_24_regular,
          ),
        ),
        body: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  padding: EdgeInsets.only(
                    left: AppSpacing.s20,
                    right: AppSpacing.s20,
                    top: AppSpacing.s16,
                    bottom: AppSpacing.s20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppPageTitle(
                        title: Text.rich(
                          TextSpan(
                            style: AppTypography.h1.copyWith(
                              color: colors.forgroundColors.neutral,
                            ),
                            children: [
                              const TextSpan(text: '총 '),
                              TextSpan(
                                text: vm.totalAmountText,
                                style: AppTypography.h1.copyWith(
                                  color: colors.forgroundColors.primary,
                                ),
                              ),
                              const TextSpan(text: '을\n'),
                              TextSpan(
                                text: '${vm.participantCount}명',
                                style: AppTypography.h1.copyWith(
                                  color: colors.forgroundColors.primary,
                                ),
                              ),
                              const TextSpan(text: '이 정산해요'),
                            ],
                          ),
                        ),
                        subText: vm.isParticipantsOnly
                            ? '변경하시는 친구의 인원 수을 확인해 주세요.'
                            : '변경하시는 정산 금액과 선택한 친구를 확인해 주세요.'
                      ),
                      SizedBox(height: AppSpacing.s28),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.only(
                          right: AppSpacing.s16,
                          left: AppSpacing.s16,
                          bottom: AppSpacing.s16,
                          top: AppSpacing.s6,
                        ),
                        decoration: BoxDecoration(
                          color: colors.surfaceColors.subtle,
                          borderRadius: BorderRadius.circular(AppRadius.r12),
                          boxShadow: [
                            BoxShadow(
                              color: colors.shadowColors.neutral.withValues(
                                  alpha: 0.02),
                              offset: const Offset(0, 20),
                              blurRadius: 30,
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            ...(vm.settlement?.participants ?? []).map((participant) {
                              final isMe = participant.paymentStatus == PaymentStatus.PAID.serverKey;
                              final isLocked = vm.lastAutoUserId == participant.userId;
                              return AppAvatarWithLabel(
                                imageUrl: participant.imageUrl,
                                label: participant.nickname,
                                labelSuffixWidget: isMe
                                    ? Container(
                                  height: 18,
                                  width: 18,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: colors.surfaceColors.primarySubtle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      '나',
                                      style: AppTypography.label4Medium.copyWith(
                                        color: colors.forgroundColors.primary,
                                      ),
                                    ),
                                  ),
                                )
                                    : null,
                                suffixWidget: AppAmountInput(
                                  key: ValueKey(participant.userId),
                                  value: participant.owedAmount,
                                  enabled: true,
                                  isLocked: isLocked,
                                  isError: participant.owedAmount < 0 || participant.owedAmount > (vm.settlement?.totalAmount ?? 0),
                                  onChanged: (value) {
                                    vm.updateParticipantAmount(participant.userId, value);
                                  },
                                ),
                              );
                            }),
                            SizedBox(height: AppSpacing.s12),
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.only(
                                left: AppSpacing.s16,
                                right: AppSpacing.s16,
                                top: AppSpacing.s12,
                                bottom: AppSpacing.s12,
                              ),
                              decoration: BoxDecoration(
                                color: colors.surfaceColors.neutralSubtler,
                                borderRadius: BorderRadius.circular(AppRadius.r8),
                              ),
                              child: Column(
                                children: [
                                  SizedBox(height: AppSpacing.s4),
                                  _buildInfoRow('가맹점명', vm.settlement?.settlementOption?.storeName ?? '-', colors),
                                  SizedBox(height: AppSpacing.s12),
                                  _buildInfoRow('결제 금액', vm.totalAmountText, colors),
                                  SizedBox(height: AppSpacing.s12),
                                  _buildInfoRow('마감 일자', vm.formatDate(vm.settlement?.dueDate), colors),
                                  SizedBox(height: AppSpacing.s12),
                                  _buildInfoRow('결제 일자', vm.formatDate(vm.settlement?.paymentDate), colors),
                                  AnimatedSize(
                                    duration: const Duration(milliseconds: 200),
                                    curve: Curves.easeInOut,
                                    child: Column(
                                      children: vm.isExpanded
                                          ? [
                                        SizedBox(height: AppSpacing.s12),
                                        AppDivider(
                                          direction: DividerDirection.horizontal,
                                          height: 1,
                                        ),
                                        SizedBox(height: AppSpacing.s12),
                                        ...(vm.settlement?.settlementOption?.items ?? [])
                                            .asMap()
                                            .entries
                                            .expand((entry) {
                                          final i = entry.key;
                                          final item = entry.value;
                                          return [
                                            _buildInfoRow(
                                              '${item.name} ${item.quantity}개',
                                              '${vm.formatNumber((item.price ?? 0) * (item.quantity ?? 0))}원',
                                              colors,
                                            ),
                                            if (i != (vm.settlement?.settlementOption?.items?.length ?? 1) - 1)
                                              SizedBox(height: AppSpacing.s12),
                                          ];
                                        }),
                                      ]
                                          : [],
                                    ),
                                  ),
                                  SizedBox(height: AppSpacing.s4),
                                  AppGhostButton(
                                    label: vm.isExpanded ? '접기' : '더보기',
                                    type: AppGhostButtonType.secondary,
                                    size: AppGhostButtonSize.sm,
                                    isFullWidth: false,
                                    isLoading: false,
                                    suffixIcon: vm.isExpanded
                                        ? FluentIcons.chevron_up_24_regular
                                        : FluentIcons.chevron_down_24_regular,
                                    onPressed: () => _onToggleExpanded(vm),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: AppSpacing.s20,
                    right: AppSpacing.s20,
                    bottom: AppSpacing.s20,
                  ),
                  child: AppButton(
                    onPressed: vm.hasError ? null :  () {
                      final colors = Theme.of(context).extension<AppColorScheme>()!;
                      print(colors.forgroundColors.neutralSubtle);
                      AppMenuBottomSheet.show(
                        context: context,
                        title: '이미지 업로드',
                        items: [
                          AppMenuListItem(
                            label: '카카오톡으로 정산하기',
                            leadingSvg: 'assets/svg/logo_kakaotalk.svg',
                            showTrailing: true,
                          ),
                          AppMenuListItem(
                            label: '토스로 정산하기',
                            leadingPng: 'assets/png/Toss_Symbol_Primary.png',
                            showTrailing: true,
                          ),
                          AppMenuListItem(
                            label: '링크 공유하기',
                            leadingIcon: FluentIcons.share_android_24_regular,
                            leadingIconColor: colors.forgroundColors.neutralSubtle,
                            showTrailing: true,
                          ),
                        ],
                        onItemTap: (item) async {
                          Navigator.pop(context);
                          if (item == '카카오톡으로 정산하기') {
                            await vm.useKakaoSettlementService();
                          } else if (item == '토스로 정산하기') {
                            await vm.useTossSettlementService();
                          } else if (item == '링크 공유하기') {
                            await vm.useLinkSettlementServcie();
                          }
                        },
                      ).then((_) {
                        FocusManager.instance.primaryFocus?.unfocus();
                      });
                    },
                    type: AppButtonType.primary,
                    size: ButtonSize.xl,
                    isFullWidth: true,
                    label: vm.isParticipantsOnly
                        ? '정산 인원 수 추가하기'
                        : '정산 수정하기'
                  ),
                ),
              ),
            ],
          ),
        )
    );
  }

  Future<void> _handleUpdate() async {
    final vm = context.read<SettlementModifyConfirmViewModel>();
    if (vm.initModifySettlement?.modifyType == ModifySettlementType.participants) {
      final result = await vm.updateSettlementParticipants();
      if (result && mounted) {
        context.pop();
      }
    } else {
      final updateSettlementResult = await vm.updateSettlement();
      final updateParticipantsResult = await vm.updateSettlementParticipants();
      if (updateSettlementResult && updateParticipantsResult && mounted) {
        context.pop();
        context.pop();
      }
    }
  }

  Widget _buildInfoRow(String label, String value, AppColorScheme colors) {
    return Row(
      children: [
        Text(
          label,
          style: AppTypography.b2Regular.copyWith(
            color: colors.forgroundColors.neutralSubtler,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: AppTypography.b2Regular.copyWith(
            color: colors.forgroundColors.neutralSubtle,
          ),
        ),
      ],
    );
  }
}