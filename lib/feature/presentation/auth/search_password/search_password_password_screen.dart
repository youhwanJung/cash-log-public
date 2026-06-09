
import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/custom/app_rule_item.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/common_widget/title/app_page_title.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/auth/signup/signup_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart' hide TextInputType;
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SearchPasswordPasswordScreen extends StatefulWidget {
  const SearchPasswordPasswordScreen({super.key});

  @override
  State<SearchPasswordPasswordScreen> createState() => _SearchPasswordPasswordScreenState();
}

class _SearchPasswordPasswordScreenState extends State<SearchPasswordPasswordScreen> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SignupViewModel>().addListener(_onViewModelChanged);
    });
  }

  void _onViewModelChanged() {
    if (!mounted) return;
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
                            '비밀번호 재설정',
                            style: AppTypography.h1.copyWith(
                              color: colors.forgroundColors.neutral,
                            ),
                          ),
                          subText: '새로운 비밀번호를 입력해 주세요.',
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
                      ? () async {
                    final result = await vm.resetPassword();
                    if(!result) return;
                    context.push(AppRoutePath.SEARCH_PASSWORD_CONFIRM_SCREEN);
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