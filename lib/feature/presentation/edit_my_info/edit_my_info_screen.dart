// notification_screen.dart

import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/avatar/app_avatar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/button/app_ghost_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/notification_list/notification_item.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/core/util/phone_number_formatter.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_response_dto.dart';
import 'package:cash_log_app/feature/presentation/edit_my_info/edit_my_info_view_model.dart';
import 'package:cash_log_app/feature/presentation/notification/notification_view_model.dart';
import 'package:cash_log_app/feature/presentation/notification/skeleton/notification_screen_skeleton.dart';
import 'package:cash_log_app/feature/presentation/online_status_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart' hide TextInputType;
import 'package:flutter/services.dart' hide TextInputType;
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class EditMyInfoScreen extends StatefulWidget {
  const EditMyInfoScreen({super.key});

  @override
  State<EditMyInfoScreen> createState() => _EditMyInfoScreenState();
}

class _EditMyInfoScreenState extends State<EditMyInfoScreen> {
  final _nicknameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _verificationCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final vm = context.read<EditMyInfoViewModel>();
      vm.addListener(_onViewModelChanged);
      await vm.getMyInfo();
      _nicknameController.text = vm.nickname;
      _phoneController.text = vm.phone.replaceAllMapped(
        RegExp(r'^(\d{3})(\d{4})(\d{4})$'),
            (m) => '${m[1]}-${m[2]}-${m[3]}',
      );
      _emailController.text = vm.email;
    });
  }

  void _onViewModelChanged() {
    final vm = context.read<EditMyInfoViewModel>();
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
    _verificationCodeController.dispose();
    _nicknameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<EditMyInfoViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
      backgroundColor: colors.backgroundColors.normal,
      appBar: CommonAppBar(
        type: AppBarType.subIcon,
        centerWidget: Text(
          "정보수정",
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
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SingleChildScrollView(
          child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(
                AppSpacing.s20,
              ),
              color: colors.backgroundColors.normal,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppAvatar(
                    imageUrl: vm.pickedImage != null ? null : vm.imageUrl,
                    image: vm.pickedImage,
                    type: AppAvatarType.placeholder,
                    size: AppAvatarSize.lg,
                    onPressed: () async {
                      await vm.pickImageFromGallery();
                    },
                    bottomRightIcon: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.surfaceColors.neutralSubtle,
                      ),
                      child: Center(
                        child: Icon(
                          FluentIcons.edit_24_filled,
                          size: AppIconSize.icon12,
                          color: colors.forgroundColors.inverseStatic,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: AppSpacing.s16,),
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
                  SizedBox(height: AppSpacing.s16,),
                  AppTextInput(
                    label: Text(
                      '이메일',
                      style: AppTypography.label2Medium.copyWith(
                        color: colors.forgroundColors.neutral,
                      ),
                    ),
                    controller: _emailController,
                    readOnly: true,
                    hint: '이메일 입력',
                    enabled: true,
                  ),
                  SizedBox(height: AppSpacing.s16,),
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
                      onPressed: vm.isPhoneValid && vm.isPhoneChanged && !vm.isVerificationCodeRequested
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
                  AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: vm.isVerificationRequested
                        ? Column(
                      children: [
                        SizedBox(height: AppSpacing.s16,),
                        Padding(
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
                                FocusScope.of(context).unfocus();
                                await vm.verifyPhoneSmsCode();
                              }
                                  : null,
                              type: AppGhostButtonType.primary,
                              size: AppGhostButtonSize.md,
                              isFullWidth: false,
                              isLoading: vm.isVerifyPhoneSmsLoading,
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
                      ],
                    )
                        : const SizedBox.shrink(),
                  ),
                  if(!vm.isVerificationRequested) SizedBox(height: AppSpacing.s16,),
                  AppButton(
                    isLoading: false,
                    isFullWidth: true,
                    type: AppButtonType.tertiary,
                    size: ButtonSize.lg,
                    label: '비밀번호 변경',
                    onPressed: () {
                      final rootContext = Navigator.of(context, rootNavigator: true).context;
                      AppConfirmBottomSheet.show(
                          context: rootContext,
                          type: AppConfirmBottomSheetType.warning,
                          title: "비밀번호 변경",
                          message: "비밀번호 변경을 하게되면 현제 계정에서 로그아웃됩니다.\n비밀번호 변경을 하시곘습니까?",
                          onConfirm: () async {
                            context.read<OnlineStatusViewModel>().stop();
                            await SecureStorage.clearAll();
                            if (!context.mounted) return;
                            context.go(AppRoutePath.SEARCH_PASSWORD_EMAIL_SCREEN);
                          }
                      );
                    },
                  ),
                ],
              )
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.s20),
          child: AppButton(
            isLoading: vm.isEditMyInfoLoading,
            isFullWidth: true,
            type: AppButtonType.primary,
            size: ButtonSize.lg,
            label: '수정',
            onPressed: vm.canSubmit ? () async {
              final success = await vm.editMyInfo();
              if (success && context.mounted) {
                context.pop(true);
              }
            } : null,// null이면 비활성화
          ),
        ),
      ),
    );
  }
}