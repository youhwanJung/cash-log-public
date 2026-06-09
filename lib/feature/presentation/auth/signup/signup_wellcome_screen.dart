import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/button/app_ghost_button.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/navigation/app_router.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/domain/model/signup_status.dart';
import 'package:cash_log_app/feature/presentation/auth/signup/signup_view_model.dart';
import 'package:cash_log_app/feature/presentation/online_status_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SignupWellcomeScreen extends StatefulWidget {
  final SignupStatus signupStatus;

  const SignupWellcomeScreen({
    super.key,
    required this.signupStatus,
  });

  @override
  State<SignupWellcomeScreen> createState() => _SignupWellcomeScreenState();
}

class _SignupWellcomeScreenState extends State<SignupWellcomeScreen> {

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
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
              AppRouter.router.go(AppRoutePath.LOGIN);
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
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: AppSpacing.s20),
                        SizedBox(
                          width: 60,
                          height: 60,
                          child: Center(
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: colors.forgroundColors.primary,
                              ),
                              child: Center(
                                child: Icon(
                                  FluentIcons.checkmark_24_filled,
                                  size: AppIconSize.icon28,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: AppSpacing.s12,),
                        Text(
                          "회원가입 완료!",
                          style: AppTypography.b2Medium.copyWith(
                            color: colors.forgroundColors.primary
                          )
                        ),
                        SizedBox(height: AppSpacing.s6,),
                        Text(
                          "${vm.signupStatus?.nickname}님, 환영합니다.",
                          style: AppTypography.h1.copyWith(
                            color: colors.forgroundColors.neutral
                          )
                        ),
                        SizedBox(height: AppSpacing.s6,),
                        Text(
                          "${vm.signupStatus?.nickname}님의 회원가입이 완료되었습니다.\n다양한 서비스를 이용해 보세요!",
                          textAlign: TextAlign.center,
                          style: AppTypography.b2Regular.copyWith(
                            color: colors.forgroundColors.neutralSubtler,
                          ),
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
                child: Column(
                  children: [
                    AppButton(
                      onPressed: true ? () => {} : null,
                      type: AppButtonType.primary,
                      size: ButtonSize.xl,
                      isFullWidth: true,
                      label: '계좌 연동하기',
                    ),
                    SizedBox(height: AppSpacing.s4),
                    GestureDetector(
                      child: Container(
                        padding: EdgeInsets.only(top: AppSpacing.s8, bottom: AppSpacing.s8),
                        child:  AppGhostButton(
                          type: AppGhostButtonType.secondary,
                          size: AppGhostButtonSize.md,
                          isFullWidth: false,
                          isLoading: false,
                          label: vm.signupStatus?.provider == 'LOCAL' ? '메인화면으로' : '로그인 화면으로',
                          onPressed: () async {
                            final onlineStatusVm = context.read<OnlineStatusViewModel>();
                            switch (vm.signupStatus?.provider) {
                              case 'LOCAL':
                                {
                                  final success = await vm.login();
                                  if (!mounted) return;
                                  if (success) {
                                    onlineStatusVm.start();
                                    context.go(AppRoutePath.MAIN);
                                  } else {
                                    AppDialog.show(
                                      context: context,
                                      title: vm.errorState?.title ?? '오류',
                                      message: vm.errorState?.message ?? '다시 시도해 주세요.',
                                    );
                                  }
                                }
                              case 'KAKAO':
                                {
                                  if (!mounted) return;
                                  context.go(AppRoutePath.LOGIN);
                                }
                              case 'NAVER':
                                {
                                  if (!mounted) return;
                                  context.go(AppRoutePath.LOGIN);
                                }
                              case 'GOOGLE':
                                {
                                  if (!mounted) return;
                                  context.go(AppRoutePath.LOGIN);
                                }
                              default:
                                break;
                            }
                          },
                        ),
                      )
                    ),
                  ],
                )
              ),
            ),
          ],
        ),
      ),
    );
  }
}
