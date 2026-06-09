
import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/custom/app_rule_item.dart';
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

class SignupPasswordScreen extends StatefulWidget {
  final SignupStatus signupStatus;

  const SignupPasswordScreen({
    super.key,
    required this.signupStatus,
  });

  @override
  State<SignupPasswordScreen> createState() => _SignupPasswordScreenState();
}

class _SignupPasswordScreenState extends State<SignupPasswordScreen> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SignupViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    if (!vm.isPasswordValid && _confirmController.text.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _passwordController.clear();
        _confirmController.clear();
      });
    }

    final passwordRules = {
      '8~16자': vm.isLengthValid,
      '영문 대소문자': vm.isLetterValid,
      '숫자': vm.isNumberValid,
      '특수문자': vm.isSpecialValid,
    };

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CommonAppBar(
          type: AppBarType.subIcon,
          leadingWidget: AppGhostIcon(
            onPressed: () {
              _passwordController.clear();
              _confirmController.clear();
              context.read<SignupViewModel>().resetPasswordInfo();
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
                            '비밀번호 입력',
                            style: AppTypography.h1.copyWith(
                              color: colors.forgroundColors.neutral,
                            ),
                          ),
                          subText: '로그인에 사용할 비밀번호를 입력해 주세요',
                        ),
                        SizedBox(height: AppSpacing.s28),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          child: vm.isPasswordValid
                              ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppTextInput(
                                type: TextInputType.password,
                                controller: _confirmController,
                                label: Text(
                                  '비밀번호 확인',
                                  style: AppTypography.label2Medium.copyWith(
                                    color: colors.forgroundColors.neutral,
                                  ),
                                ),
                                hint: '비밀번호 다시 입력',
                                onChanged: vm.onPasswordConfirmChanged,
                                enabled: true,
                              ),
                              SizedBox(height: AppSpacing.s8,),
                              AppRuleItem(label: "비밀번호 일치", isValid: vm.isPasswordConfirmValid,),
                              SizedBox(height: AppSpacing.s20),
                            ],
                          )
                              : const SizedBox.shrink(),
                        ),
                        AppTextInput(
                          type:  TextInputType.password,
                          controller: _passwordController,
                          label: Text(
                            '비밀번호',
                            style: AppTypography.label2Medium.copyWith(
                              color: colors.forgroundColors.neutral,
                            ),
                          ),
                          readOnly: false,
                          hint: '비밀번호 입력',
                          onChanged: vm.onPasswordChanged,
                          enabled: true,
                        ),
                        SizedBox(height: AppSpacing.s8,),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: passwordRules.entries
                              .expand((e) => [
                            AppRuleItem(label: e.key, isValid: e.value,),
                            if (e.key != passwordRules.keys.last)
                              SizedBox(width: AppSpacing.s8),
                          ])
                              .toList(),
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
                  onPressed: vm.isPasswordConfirmValid
                      ? () {
                    vm.updatePassword();
                    switch (vm.signupStatus?.provider) {
                      case 'LOCAL':
                        context.push(AppRoutePath.SIGNUP_NICKNAME, extra: vm.signupStatus);
                      case 'KAKAO':
                      case 'NAVER':
                      case 'GOOGLE':
                        context.push(AppRoutePath.SIGNUP_NICKNAME, extra: vm.signupStatus);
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