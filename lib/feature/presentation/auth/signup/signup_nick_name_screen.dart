import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/custom/app_rule_item.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/common_widget/title/app_page_title.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/domain/model/signup_status.dart';
import 'package:cash_log_app/feature/presentation/auth/signup/signup_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SignupNickNameScreen extends StatefulWidget {
  final SignupStatus signupStatus;

  const SignupNickNameScreen({
    super.key,
    required this.signupStatus,
  });

  @override
  State<SignupNickNameScreen> createState() => _SignupNickNameScreenState();
}

class _SignupNickNameScreenState extends State<SignupNickNameScreen> {
  final _nicknameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SignupViewModel>().addListener(_onViewModelChanged);
    });
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
  }

  void _onViewModelChanged() {
    final vm = context.read<SignupViewModel>();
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
  Widget build(BuildContext context) {
    final vm = context.watch<SignupViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CommonAppBar(
          type: AppBarType.subIcon,
          leadingWidget: AppGhostIcon(
            onPressed: () {
              _nicknameController.clear();
              context.read<SignupViewModel>().resetNicknameInfo();
              context.pop();
            },
            type: AppGhostIconType.secondary,
            size: AppGhostIconSize.lg,
            isLoading: false,
            icon: FluentIcons.chevron_left_24_regular,
          ),
        ),
        backgroundColor: colors.backgroundColors.normal,
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: AppSpacing.s16,
                    right: AppSpacing.s20,
                    left: AppSpacing.s20,
                    bottom: AppSpacing.s20,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppPageTitle(
                          title: Text(
                            '닉네임 입력',
                            style: AppTypography.h1.copyWith(
                              color: colors.forgroundColors.neutral,
                            ),
                          ),
                          subText: '서비스에서 사용할 닉네임을 입력해 주세요.',
                        ),
                        SizedBox(height: AppSpacing.s28),
                        AppTextInput(
                          label: Text(
                            '닉네임',
                            style: AppTypography.label2Medium.copyWith(
                              color: colors.forgroundColors.neutral,
                            ),
                          ),
                          controller: _nicknameController,
                          readOnly: false,
                          hint: '닉네임 입력',
                          onChanged: vm.onNicknameChanged,
                          enabled: true,
                        ),
                        SizedBox(height: AppSpacing.s8,),
                        AppRuleItem(label: '2~10자 이내', isValid: vm.isNicknameLengthValid),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // 버튼이 키보드 위에 붙음
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: AppSpacing.s20,
                  right: AppSpacing.s20,
                  bottom: AppSpacing.s20,
                ),
                child: AppButton(
                  onPressed: vm.isNicknameLengthValid
                      ? () async {
                    vm.updateNickname();
                    switch (vm.signupStatus?.provider) {
                      case 'LOCAL':
                        final success = await vm.signUpLocal();
                        if (!mounted) return;
                        if (success) {
                          context.push(AppRoutePath.SIGNUP_WELLCOME, extra: vm.signupStatus);
                        }
                      case 'KAKAO':
                        {
                          final success = await vm.signUpSocial();
                          if (!mounted) return;
                          if (success) {
                            context.push(AppRoutePath.SIGNUP_WELLCOME, extra: vm.signupStatus);
                          }
                        }
                      default:
                        break;
                    }
                  }
                      : null,
                  type: AppButtonType.primary,
                  size: ButtonSize.xl,
                  isFullWidth: true,
                  label: '다음',
                  isLoading: vm.isLocalSignUpLoading,
                ),

              ),
            ),
          ],
        ),
      ),
    );
  }
}
