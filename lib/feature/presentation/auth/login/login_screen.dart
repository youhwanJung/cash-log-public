import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/button/app_ghost_button.dart';
import 'package:cash_log_app/core/common_widget/button/app_sns_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_font_size.dart';
import 'package:cash_log_app/core/theme/typograhy/app_font_weight.dart';
import 'package:cash_log_app/core/theme/typograhy/app_line_height.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/online_status_view_model.dart';
import 'package:flutter/material.dart' hide TextInputType;
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'login_view_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LoginViewModel>().addListener(_onViewModelChanged);
    });
  }

  void _onViewModelChanged() {
    if (!mounted) return;
    final vm = context.read<LoginViewModel>();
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
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final vm = context.watch<LoginViewModel>();
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: CommonAppBar(type: AppBarType.empty),
        backgroundColor: colors.backgroundColors.normal,
        bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.s20,
                right: AppSpacing.s20,
                bottom: AppSpacing.s20,
              ),
              child: AppButton(
                onPressed: () async {
                  final result = await vm.signupWithLocal();
                  if(result == null) return;
                  context.push(
                    AppRoutePath.SIGNUP_TERMS,
                    extra: result,
                  );
                },
                type: AppButtonType.tertiary,
                size: ButtonSize.xl,
                isFullWidth: true,
                label: '계정이 없으신가요? 회원가입하기',
              ),
            ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
              top: AppSpacing.s16,
              right: AppSpacing.s20,
              bottom: AppSpacing.s20,
              left: AppSpacing.s20,
            ),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(
                    "로그인",
                    style: TextStyle(
                        fontSize: AppFontSize.display1,
                        fontWeight: AppFontWeight.bold,
                        height: AppLineheight.display1 / AppFontSize.display1
                    ),
                  ),
                  SizedBox(height: AppSpacing.s32,),
                  AppTextInput(
                    hint: '이메일 입력',
                    controller: _emailController,
                    onChanged: vm.onEmailChanged,
                    // infoMessage: '인풋 도움말 메시지',
                    // errorText: '올바른 값을 입력해주세요',
                    enabled: true,
                    readOnly: false,
                  ),
                  SizedBox(height: AppSpacing.s8,),
                  AppTextInput(
                    type: TextInputType.password,
                    hint: '비밀번호 입력',
                    controller: _passwordController,
                    onChanged: vm.onPasswordChanged,
                    // infoMessage: '인풋 도움말 메시지',
                    // errorText: '올바른 값을 입력해주세요',
                    enabled: true,
                    readOnly: false,
                  ),
                  SizedBox(height: AppSpacing.s16,),
                  AppButton(
                    type: AppButtonType.primary,
                    size: ButtonSize.xl,
                    isFullWidth: true,
                    label: '로그인',
                    isLoading: vm.isLoginLoading,
                    onPressed: () async {
                      final onlineStatusVm = context.read<OnlineStatusViewModel>();
                      final success = await vm.login();
                      if (!mounted) return;
                      if (success) {
                        onlineStatusVm.start();
                        context.go(AppRoutePath.MAIN);
                      }
                    },
                  ),
                  SizedBox(height: AppSpacing.s16,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      AppGhostButton(
                        onPressed: () {
                          context.push(AppRoutePath.SEARCH_EMAIL_PHONE);
                        },
                        type: AppGhostButtonType.secondary,
                        size: AppGhostButtonSize.sm,
                        isFullWidth: false,
                        isLoading: false,
                        label: '이메일 찾기',
                      ),
                      SizedBox(width: AppSpacing.s12,),
                      AppDivider(
                        direction: DividerDirection.vertical,
                        type: DividerType.strong,
                        height: AppSpacing.s12,
                      ),
                      SizedBox(width: AppSpacing.s12,),
                      AppGhostButton(
                        onPressed: () {
                          context.push(AppRoutePath.SEARCH_PASSWORD_EMAIL_SCREEN);
                        },
                        type: AppGhostButtonType.secondary,
                        size: AppGhostButtonSize.sm,
                        isFullWidth: false,
                        isLoading: false,
                        label: '비밀번호 찾기',
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.s40,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: AppDivider(
                          direction: DividerDirection.horizontal,
                          type: DividerType.default_,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s6),
                        child: Text(
                          "SNS 계정으로 로그인",
                          style: AppTypography.c1Regular.copyWith(
                            color: colors.forgroundColors.neutralSubtle,
                          ),
                        ),
                      ),
                      Expanded(
                        child: AppDivider(
                          direction: DividerDirection.horizontal,
                          type: DividerType.default_,
                        ),
                      ),
                    ]
                  ),
                  SizedBox(height: AppSpacing.s16,),
                  AppSnsButton(
                    isFullWidth: true,
                    type: AppSnsButtonType.kakao,
                    isLoading: vm.isKakaoLoginLoading,
                    onPressed: () async {
                      final result = await vm.loginWithKakao();
                      if(result == null) return;
                      if(result.isNewUser!) {
                        context.push(AppRoutePath.SIGNUP_TERMS, extra: result);
                      }else {
                        if (!mounted) return;
                        final onlineStatusVm = context.read<OnlineStatusViewModel>();
                        onlineStatusVm.start();
                        context.go(AppRoutePath.MAIN);
                      }

                    },
                  ),
                  SizedBox(height: AppSpacing.s8,),
                  AppSnsButton(
                    isFullWidth: true,
                    type: AppSnsButtonType.naver,
                    isLoading: vm.isNaverLoginLoading,
                    onPressed: () async {
                      final result = await vm.loginWithNaver();
                      if(result == null) return;
                      if(result.isNewUser!) {
                        context.push(AppRoutePath.SIGNUP_TERMS, extra: result);
                      }else {
                        if (!mounted) return;
                        final onlineStatusVm = context.read<OnlineStatusViewModel>();
                        onlineStatusVm.start();
                        context.go(AppRoutePath.MAIN);
                      }
                    }
                  ),
                  SizedBox(height: AppSpacing.s8,),
                  AppSnsButton(
                    isFullWidth: true,
                    type: AppSnsButtonType.google,
                    isLoading: vm.isGoogleLoginLoading,
                    onPressed: () async {
                      final result = await vm.loginWithGoogle();
                      if(result == null) {
                        return;
                      }
                      if(result.isNewUser!) {
                        context.push(AppRoutePath.SIGNUP_TERMS, extra: result);
                      }else {
                        if (!mounted) return;
                        final onlineStatusVm = context.read<OnlineStatusViewModel>();
                        onlineStatusVm.start();
                        context.go(AppRoutePath.MAIN);
                      }
                    },
                  ),
                ],
              ),
            )
          ),
        ),
      ),
    );
  }
}