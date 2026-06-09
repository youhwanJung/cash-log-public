// notification_screen.dart

import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/avatar/app_avatar_with_lavel.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/button/app_link_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/list/app_list_item.dart';
import 'package:cash_log_app/core/common_widget/selection/app_check_box.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/common_widget/title/app_page_title.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/auth/signout/signout_view_model.dart';
import 'package:cash_log_app/feature/presentation/my_menu/my_menu_view_model.dart';
import 'package:cash_log_app/feature/presentation/my_menu/skeleton/my_menu_avatar_skeleton.dart';
import 'package:cash_log_app/feature/presentation/online_status_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SignoutScreen extends StatefulWidget {
  const SignoutScreen({super.key});

  @override
  State<SignoutScreen> createState() => _SignoutScreenState();
}

class _SignoutScreenState extends State<SignoutScreen> {
  final _etcController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SignoutViewModel>().addListener(_onViewModelChanged);
    });
  }

  void _onViewModelChanged() {
    final vm = context.read<SignoutViewModel>();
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

  final List<String> _withdrawalReason = [
    '기능 쓰기가 어려워요.',
    '원하는 콘텐츠가 없어요.',
    '자주 사용하지 않게 돼요.',
    '개인정보 유출이 걱정돼요.',
    '기타 (직접 입력)',
  ];

  @override
  void dispose() {
    _etcController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final vm = context.watch<SignoutViewModel>();

    return Scaffold(
      backgroundColor: colors.backgroundColors.normal,
      appBar: CommonAppBar(
        backgroundColor: colors.backgroundColors.normal,
        type: AppBarType.subIcon,
        centerWidget: Text(
          "고객센터",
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
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                  child: Container(
                    padding: EdgeInsets.only(
                        top: AppSpacing.s16,
                        left: AppSpacing.s20,
                        right: AppSpacing.s20,
                        bottom: AppSpacing.s20
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppPageTitle(
                          title: Text(
                            '회원 탈퇴',
                            style: AppTypography.h1.copyWith(
                              color: colors.forgroundColors.neutral,
                            ),
                          ),
                          subText: '저희 서비스에 불편한 점이 있으셨나요? 소중한 의견을 들려주세요.',
                        ),
                        SizedBox(height: AppSpacing.s28,),
                        Column(
                          children: _withdrawalReason.map((label) => _buildTermItem(label, colors, vm)).toList(),
                        ),
                        AppTextInput(
                          controller: _etcController,
                          readOnly: false,
                          hint: '직접 입력',
                          onChanged: vm.onEtcChanged,
                          enabled: vm.withdrawlReasonChecked[4],
                        ),
                        SizedBox(height: AppSpacing.s20,),
                        Container(
                          padding: EdgeInsets.only(
                            top: AppSpacing.s12,
                            right: AppSpacing.s16,
                            left: AppSpacing.s16,
                            bottom: AppSpacing.s12
                          ),
                          width: double.infinity,
                          decoration: BoxDecoration(
                              color: colors.surfaceColors.neutralSubtlest,
                              borderRadius: BorderRadius.circular(AppRadius.r8)
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    FluentIcons.warning_24_filled,
                                    size: AppIconSize.icon16,
                                    color: colors.forgroundColors.negative,
                                  ),
                                  const SizedBox(width: AppSpacing.s6),
                                  Text(
                                    "탈퇴 전 꼭 확인해 주세요!",
                                    style: AppTypography.b2Medium.copyWith(
                                        color: colors.forgroundColors.neutral
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(height: AppSpacing.s6,),
                              Text(
                                "회원님께서 사용하시던 계정의 모든 데이터는 탈퇴 즉시 삭제되며, 한 번 삭제된 데이터는 어떤 방법으로도 복구할 수 없습니다.",
                                style: AppTypography.b2Regular.copyWith(
                                    color: colors.forgroundColors.neutralSubtler
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.s20),
          child: AppButton(
            isLoading: vm.isDisableUserLoading,
            isFullWidth: true,
            type: AppButtonType.negative,
            size: ButtonSize.xl,
            label: '회원 탈퇴',
              onPressed: () async {
                final success = await vm.disableUser();
                if (success && context.mounted) {
                  context.read<OnlineStatusViewModel>().stop();
                  context.go(AppRoutePath.LOGIN);
                }
              }
          ),
        ),
      ),
    );
  }

  Widget _buildTermItem(String label, AppColorScheme colors, SignoutViewModel vm) {
    final index = _withdrawalReason.indexOf(label);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s8),
      child: Row(
        children: [
          Expanded(
            child: AppCheckbox(
              value: vm.withdrawlReasonChecked[index]
                  ? AppCheckboxState.selected
                  : AppCheckboxState.unselected,
              label: label,
              onChanged: (state) => vm.onWithdrawlResonChanged(index, state),
            ),
          ),
        ],
      ),
    );
  }
}
