import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/button/app_ghost_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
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
import 'package:flutter/material.dart' hide TextInputType;
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SignupEmailScreen extends StatefulWidget {
  final SignupStatus signupStatus;

  const SignupEmailScreen({
    super.key,
    required this.signupStatus,
  });

  @override
  State<SignupEmailScreen> createState() => _SignupEmailScreenState();
}

class _SignupEmailScreenState extends State<SignupEmailScreen> {
  final _emailController = TextEditingController();
  final _emailVerificationCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SignupViewModel>().addListener(_onViewModelChanged);
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _emailVerificationCodeController.dispose();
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
              _emailController.clear();
              context.read<SignupViewModel>().resetEmailInfo();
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
                            '이메일 입력',
                            style: AppTypography.h1.copyWith(
                              color: colors.forgroundColors.neutral,
                            ),
                          ),
                          subText: '로그인에 사용할 이메일을 입력해 주세요.',
                        ),
                        SizedBox(height: AppSpacing.s28),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          child: vm.isEmailVerificationRequested
                              ? Padding(
                            padding: const EdgeInsets.only(bottom: AppSpacing.s20),
                            child: AppTextInput(
                              // readOnly: vm.isEmailVerificationCodeRequested,
                              type: TextInputType.prefixSuffix,
                              controller: _emailVerificationCodeController,
                              label: Text(
                                '인증번호',
                                style: AppTypography.label2Medium.copyWith(
                                  color: colors.forgroundColors.neutralSubtle,
                                ),
                              ),
                              suffixWidget: AppGhostButton(
                                onPressed: vm.isEmailVerificationCodeValid
                                    ? () async {
                                  FocusScope.of(context).unfocus(); // 포커스 해제
                                  vm.verifyEmailCode();
                                }
                                    : null,
                                type: AppGhostButtonType.primary,
                                size: AppGhostButtonSize.md,
                                isFullWidth: false,
                                isLoading: vm.isVerifyEmailSmsLoading,
                                label: '인증확인',
                              ),
                              hint: '인증번호 입력',
                              isSuccess: true,
                              onChanged: vm.onEmailVerificationCodeChanged,
                              enabled: !vm.isEmailVerificationCodeRequested,
                              infoMessage: vm.isEmailVerificationCodeRequested ? '인증이 완료되었습니다.' : null,
                              errorText: vm.emailVerificationError,
                            ),
                          )
                              : const SizedBox.shrink(),
                        ),
                        AppTextInput(
                          readOnly: vm.isEmailVerificationRequested,
                          type: TextInputType.prefixSuffix,
                          controller: _emailController,
                          label: Text(
                            '이메일',
                            style: AppTypography.label2Medium.copyWith(
                              color: colors.forgroundColors.neutralSubtle,
                            ),
                          ),
                          suffixButton: AppGhostButton(
                            onPressed: _emailController.text.isNotEmpty && vm.isEmailValid && !vm.isEmailVerificationCodeRequested
                                ? () async {
                              await vm.sendEmailCode();
                            }
                                : null,
                            type: AppGhostButtonType.primary,
                            size: AppGhostButtonSize.md,
                            isFullWidth: false,
                            isLoading: vm.isSendEmailLoading,
                            label: vm.isEmailVerificationRequested ? '재요청' : '인증받기',
                          ),
                          hint: '이메일 입력',
                          onChanged: vm.onEmailChanged,
                          enabled: !vm.isEmailVerificationCodeRequested,
                          errorText: _emailController.text.isNotEmpty && !vm.isEmailValid
                              ? '올바른 이메일 형식을 입력해 주세요'
                              : null,
                        ),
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
                  onPressed: vm.isEmailValid && vm.isEmailVerificationCodeRequested
                      ? () {
                    vm.updateEmail();
                    switch (vm.signupStatus?.provider) {
                      case 'LOCAL':
                        context.push(AppRoutePath.SIGNUP_PHONE, extra: vm.signupStatus);
                      case 'KAKAO':
                      case 'NAVER':
                      case 'GOOGLE':
                        context.push(AppRoutePath.SIGNUP_PHONE, extra: vm.signupStatus);
                      default:
                        break;
                    }
                  }
                      : null,
                  type: AppButtonType.primary,
                  size: ButtonSize.xl,
                  isFullWidth: true,
                  label: '동의',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}