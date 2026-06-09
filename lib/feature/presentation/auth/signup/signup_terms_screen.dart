import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/selection/app_all_check.dart';
import 'package:cash_log_app/core/common_widget/selection/app_check_box.dart';
import 'package:cash_log_app/core/common_widget/title/app_page_title.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/domain/model/signup_status.dart';
import 'package:cash_log_app/feature/presentation/auth/signup/signup_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SignupTermsScreen extends StatefulWidget {
  final SignupStatus signupStatus;

  const SignupTermsScreen({
    super.key,
    required this.signupStatus
  });

  @override
  State<SignupTermsScreen> createState() => _SignupTermsScreenState();
}

class _SignupTermsScreenState extends State<SignupTermsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SignupViewModel>().setSignupStatus(widget.signupStatus);
    });
  }

  // 약관 목록
  final List<String> _termLabels = [
    '[필수] 서비스 이용약관',
    '[필수] 개인정보수집/이용 동의',
    '[필수] 개인정보 제3자 정보제공 동의',
    '[필수] 고유식별정보 처리 동의',
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final vm = context.watch<SignupViewModel>();

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: CommonAppBar(
          type: AppBarType.subIcon,
          leadingWidget: AppGhostIcon(
            onPressed: () => context.pop(),
            type: AppGhostIconType.secondary,
            size: AppGhostIconSize.lg,
            isLoading: false,
            icon: FluentIcons.chevron_left_24_regular,
          ),
        ),
        backgroundColor: colors.backgroundColors.normal,
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.s20,
              right: AppSpacing.s20,
              bottom: AppSpacing.s20,
            ),
            child: AppButton(
              onPressed: vm.isRequiredTermsAgreed
                  ? () async {
                vm.updateAgreement();
                switch (SignupProviders.fromString(vm.signupStatus?.provider ?? '')) {
                  case SignupProviders.LOCAL:
                    context.push(AppRoutePath.SIGNUP_EMAIL, extra: vm.signupStatus);
                  case SignupProviders.KAKAO:
                    context.push(AppRoutePath.SIGNUP_EMAIL, extra: vm.signupStatus);
                  case SignupProviders.NAVER:
                    {
                      final success = await vm.signUpSocial();
                      if (!mounted) return;
                      if (success) {
                        context.push(AppRoutePath.SIGNUP_WELLCOME, extra: vm.signupStatus);
                      }
                    }
                  case SignupProviders.GOOGLE:
                    context.push(AppRoutePath.SIGNUP_PHONE, extra: vm.signupStatus);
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
        body: SingleChildScrollView(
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
                      '약관동의',
                      style: AppTypography.h1.copyWith(
                        color: colors.forgroundColors.neutral,
                      ),
                    ),
                    subText: '회원가입을 위해 필수항목에 동의해 주세요',
                  ),
                  SizedBox(height: AppSpacing.s28),
                  AppAllCheck(
                    label: '모두 동의합니다.',
                    value: vm.isAllTermsAgreed
                        ? AppAllCheckState.selected
                        : AppAllCheckState.unselected,
                    onChanged: vm.onAllTermChanged,
                    readOnly: false,
                    enabled: true,
                  ),
                  SizedBox(height: AppSpacing.s16),
                  Padding(
                    padding: const EdgeInsets.only(
                      right: AppSpacing.s8,
                      left: AppSpacing.s12,
                    ),
                    child: Column(
                      children: _termLabels.map((label) => _buildTermItem(label, colors, vm)).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTermItem(String label, AppColorScheme colors, SignupViewModel vm) {
    final index = _termLabels.indexOf(label);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s16),
      child: Row(
        children: [
          Expanded(
            child: AppCheckbox(
              indeterminate: true,
              value: vm.termsAgreed[index]
                  ? AppCheckboxState.selected
                  : AppCheckboxState.unselected,
              label: label,
              onChanged: (state) => vm.onTermChanged(index, state),
            ),
          ),
          Icon(
            FluentIcons.chevron_right_24_regular,
            size: AppIconSize.icon16,
            color: colors.forgroundColors.neutralSubtlest,
          ),
        ],
      ),
    );
  }
}