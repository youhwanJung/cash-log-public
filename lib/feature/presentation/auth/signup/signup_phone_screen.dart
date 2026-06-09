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
import 'package:cash_log_app/core/util/phone_number_formatter.dart';
import 'package:cash_log_app/feature/domain/model/signup_status.dart';
import 'package:cash_log_app/feature/presentation/auth/signup/signup_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart' hide TextInputType;
import 'package:flutter/services.dart' hide TextInputType;
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SignupPhoneScreen extends StatefulWidget {
  final SignupStatus signupStatus;

  const SignupPhoneScreen({
    super.key,
    required this.signupStatus,
  });

  @override
  State<SignupPhoneScreen> createState() => _SignupPhoneScreenState();
}

class _SignupPhoneScreenState extends State<SignupPhoneScreen> {
  final _phoneController = TextEditingController();
  final _verificationCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SignupViewModel>().addListener(_onViewModelChanged);
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _verificationCodeController.dispose();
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
              _phoneController.clear();
              _verificationCodeController.clear();
              context.read<SignupViewModel>().resetPasswordInfo();
              vm.resetPhoneInfo();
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
                            '휴대폰 본인확인',
                            style: AppTypography.h1.copyWith(
                              color: colors.forgroundColors.neutral,
                            ),
                          ),
                          subText: '서비스 이용을 위해 휴대폰 본인확인이 필요합니다.',
                        ),
                        SizedBox(height: AppSpacing.s28),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          child: vm.isVerificationRequested
                              ? Padding(
                            padding: const EdgeInsets.only(bottom: AppSpacing.s20),
                            child: AppTextInput(
                              readOnly: vm.isVerificationCodeRequested,
                              type: TextInputType.prefixSuffix,
                              controller: _verificationCodeController,
                              label: Text(
                                '인증번호',
                                style: AppTypography.label2Medium.copyWith(
                                  color: colors.forgroundColors.neutralSubtle,
                                ),
                              ),
                              suffixWidget:  AppGhostButton(
                                onPressed: vm.isVerificationCodeValid && !vm.isVerificationCodeRequested
                                    ? () async {
                                  FocusScope.of(context).unfocus(); // 포커스 해제
                                  await vm.verifyPhoneSmsCode();
                                }
                                    : null,
                                type: AppGhostButtonType.primary,
                                size: AppGhostButtonSize.md,
                                isFullWidth: false,
                                isLoading: false,
                                label: '인증받기',
                              ),
                              hint: '인증번호 입력',
                              isSuccess: true,
                              onChanged: vm.onVerificationCodeChanged,
                              enabled: true,
                              infoMessage: vm.isVerificationCodeRequested ? '인증이 완료되었습니다.' : null,
                              errorText: vm.phoneVerificationError,
                            ),
                          )
                              : const SizedBox.shrink(),
                        ),
                        AppTextInput(
                          readOnly: vm.isVerificationRequested,
                          type: TextInputType.prefixSuffix,
                          controller: _phoneController,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            PhoneNumberFormatter(),
                          ],
                          label: Text(
                            '전화번호',
                            style: AppTypography.label2Medium.copyWith(
                              color: colors.forgroundColors.neutralSubtle,
                            ),
                          ),
                          suffixButton: AppGhostButton(
                            onPressed: vm.isPhoneValid
                                ? () async {
                              await vm.sendPhoneSmsCode();
                            }
                                : null,
                            type: AppGhostButtonType.primary,
                            size: AppGhostButtonSize.md,
                            isFullWidth: false,
                            isLoading: vm.isSendPhoneSmsLoading,
                            label: vm.isVerificationRequested ? '재요청' : '인증요청',
                          ),
                          hint: '전화번호 입력',
                          onChanged: vm.onPhoneChanged,
                          enabled: true,
                        ),
                        SizedBox(height: AppSpacing.s8),
                      ],
                    ),
                  ),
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
                  onPressed: vm.isVerificationCodeValid && vm.isVerificationRequested
                      ? () async {
                    vm.updatePhone();
                    switch (vm.signupStatus?.provider) {
                      case 'LOCAL':
                        context.push(AppRoutePath.SIGNUP_PASSWORD, extra: vm.signupStatus);
                      case 'KAKAO':
                        {
                          context.push(AppRoutePath.SIGNUP_NICKNAME, extra: vm.signupStatus);
                        }
                      case 'GOOGLE':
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
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}