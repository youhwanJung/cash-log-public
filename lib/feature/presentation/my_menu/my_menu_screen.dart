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
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/my_menu/my_menu_view_model.dart';
import 'package:cash_log_app/feature/presentation/my_menu/skeleton/my_menu_avatar_skeleton.dart';
import 'package:cash_log_app/feature/presentation/online_status_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class MyMenuScreen extends StatefulWidget {
  const MyMenuScreen({super.key});

  @override
  State<MyMenuScreen> createState() => _MyMenuScreenState();
}

class _MyMenuScreenState extends State<MyMenuScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MyMenuViewModel>().addListener(_onViewModelChanged);
      context.read<MyMenuViewModel>().getMyInfo();
    });
  }

  void _onViewModelChanged() {
    final vm = context.read<MyMenuViewModel>();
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MyMenuViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
      backgroundColor: colors.backgroundColors.neutral,
      appBar: CommonAppBar(
        backgroundColor: colors.backgroundColors.neutral,
        type: AppBarType.subIcon,
        centerWidget: Text(
          "전체 메뉴",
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
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.only(
                  top: AppSpacing.s8,
                  bottom: AppSpacing.s20,
                  left: AppSpacing.s20,
                  right: AppSpacing.s20,
                ),
                color: colors.backgroundColors.neutral,
                child: Column(
                  children: [
                    vm.isLoading
                      ? const MyMenuAvatarSkeleton()
                      : AppAvatarWithLabel(
                        imageUrl: vm.userInfo?.profileImage,
                        label: vm?.userInfo?.nickname ?? '-',
                        subText: _formatPhone(vm?.userInfo?.phone ?? '-'),
                        onPressed: () {
                      },
                      suffixWidget: AppButton(
                        onPressed: () async {
                          final result = await context.push(AppRoutePath.EDIT_MY_INFO);
                          if (result == true && context.mounted) {
                            await vm.getMyInfo();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                elevation: 0,
                                content: Row(
                                  children: [
                                    Container(
                                      width: 15,
                                      height: 15,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: colors.forgroundColors.primary,
                                      ),
                                      child: Icon(
                                        FluentIcons.checkmark_24_filled,
                                        size: 10,
                                        color:  Colors.black.withValues(alpha: 0.88),
                                      ),
                                    ),
                                    SizedBox(width: AppSpacing.s6,),
                                    Text(
                                      '정보가 수정되었습니다.',
                                      style: AppTypography.b2Medium.copyWith(
                                        color: colors.forgroundColors.inverseStatic,
                                      ),
                                    ),
                                  ],
                                ),
                                backgroundColor: Colors.black.withValues(alpha: 0.88),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(AppRadius.r8),
                                ),
                                behavior: SnackBarBehavior.floating,
                                margin: EdgeInsets.only(
                                  left: AppSpacing.s20,
                                  right: AppSpacing.s20,
                                  bottom: MediaQuery.of(context).padding.bottom + AppSpacing.s20,
                                ),
                              ),
                            );
                          }
                        },
                        type: AppButtonType.tertiary,
                        size: ButtonSize.sm,
                        isFullWidth: false,
                        label: '정보수정',
                      ),
                    ),
                    SizedBox(
                      height: AppSpacing.s16,
                    ),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: colors.surfaceColors.subtle,
                        borderRadius: BorderRadius.circular(AppRadius.r12),
                        boxShadow: [
                          BoxShadow(
                            color:
                            colors.shadowColors.neutral.withValues(alpha: 0.02),
                            offset: const Offset(0, 20),
                            blurRadius: 30,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      padding: EdgeInsets.only(
                        top: AppSpacing.s16,
                        right: AppSpacing.s20,
                        bottom: AppSpacing.s8,
                        left: AppSpacing.s20,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "전체 메뉴",
                            style: AppTypography.b2Medium.copyWith(
                                color: colors.forgroundColors.neutralSubtlest),
                          ),
                          SizedBox(
                            height: AppSpacing.s8,
                          ),
                          AppListItem(
                            label: '내역',
                            padding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
                            trailingWidget: Icon(FluentIcons.chevron_right_24_regular,
                                size: AppIconSize.icon16,
                                color: colors.forgroundColors.neutralSubtler),
                            onPressed: () {
                              context.go(AppRoutePath.SETTLEMENT);
                            },
                          ),
                          AppListItem(
                            label: '지출 등록',
                            padding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
                            trailingWidget: Icon(FluentIcons.chevron_right_24_regular,
                                size: AppIconSize.icon16,
                                color: colors.forgroundColors.neutralSubtler),
                            onPressed: () {
                              context.push(AppRoutePath.EXPENSE_FROM);
                            },
                          ),
                          AppListItem(
                            label: '캘린더',
                            padding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
                            trailingWidget: Icon(FluentIcons.chevron_right_24_regular,
                                size: AppIconSize.icon16,
                                color: colors.forgroundColors.neutralSubtler),
                            onPressed: () async {
                              context.push(AppRoutePath.EXPENSE);
                            },
                          ),
                          AppListItem(
                            label: '친구',
                            padding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
                            trailingWidget: Icon(FluentIcons.chevron_right_24_regular,
                                size: AppIconSize.icon16,
                                color: colors.forgroundColors.neutralSubtler),
                            onPressed: () {
                              context.go(AppRoutePath.FRIEND);
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: AppSpacing.s16,
                    ),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: colors.surfaceColors.subtle,
                        borderRadius: BorderRadius.circular(AppRadius.r12),
                        boxShadow: [
                          BoxShadow(
                            color:
                            colors.shadowColors.neutral.withValues(alpha: 0.02),
                            offset: const Offset(0, 20),
                            blurRadius: 30,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      padding: EdgeInsets.only(
                        top: AppSpacing.s16,
                        right: AppSpacing.s20,
                        bottom: AppSpacing.s8,
                        left: AppSpacing.s20,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "고객지원",
                            style: AppTypography.b2Medium.copyWith(
                                color: colors.forgroundColors.neutralSubtlest),
                          ),
                          SizedBox(
                            height: AppSpacing.s8,
                          ),
                          AppListItem(
                            label: '공지사항',
                            padding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
                            trailingWidget: Icon(FluentIcons.chevron_right_24_regular,
                                size: AppIconSize.icon16,
                                color: colors.forgroundColors.neutralSubtler),
                            onPressed: () {
                              context.push(AppRoutePath.ANNOUNCEMENT);
                            },
                          ),
                          AppListItem(
                            label: '고객센터',
                            padding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
                            trailingWidget: Icon(FluentIcons.chevron_right_24_regular,
                                size: AppIconSize.icon16,
                                color: colors.forgroundColors.neutralSubtler),
                            onPressed: () {
                              context.push(AppRoutePath.INQUIRY_FROM);
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: AppSpacing.s16,
                    ),
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: colors.surfaceColors.subtle,
                        borderRadius: BorderRadius.circular(AppRadius.r12),
                        boxShadow: [
                          BoxShadow(
                            color:
                            colors.shadowColors.neutral.withValues(alpha: 0.02),
                            offset: const Offset(0, 20),
                            blurRadius: 30,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      padding: EdgeInsets.only(
                        top: AppSpacing.s16,
                        right: AppSpacing.s20,
                        bottom: AppSpacing.s8,
                        left: AppSpacing.s20,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "기타",
                            style: AppTypography.b2Medium.copyWith(
                                color: colors.forgroundColors.neutralSubtlest),
                          ),
                          SizedBox(
                            height: AppSpacing.s8,
                          ),
                          AppListItem(
                            label: '서비스 이용약관',
                            padding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
                            trailingWidget: Icon(FluentIcons.chevron_right_24_regular,
                                size: AppIconSize.icon16,
                                color: colors.forgroundColors.neutralSubtler),
                            onPressed: () {
                              context.push(AppRoutePath.TERMS);
                            },
                          ),
                          AppListItem(
                            label: '개인정보 처리방침',
                            padding: EdgeInsets.symmetric(vertical: AppSpacing.s12),
                            trailingWidget: Icon(FluentIcons.chevron_right_24_regular,
                                size: AppIconSize.icon16,
                                color: colors.forgroundColors.neutralSubtler),
                            onPressed: () {
                              context.push(AppRoutePath.PRIVACY);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            color: colors.backgroundColors.neutral,
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom + AppSpacing.s20,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AppLinkButton(
                  onPressed: () async {
                    await SecureStorage.clearAll();
                    if (!context.mounted) return;
                    context.read<OnlineStatusViewModel>().stop();
                    context.go(AppRoutePath.LOGIN);
                  },
                  label: "로그아웃",
                  underline: false,
                ),
                SizedBox(width: AppSpacing.s12),
                AppDivider(
                  height: 12,
                  direction: DividerDirection.vertical,
                  type: DividerType.strong,
                ),
                SizedBox(width: AppSpacing.s12),
                AppLinkButton(
                  onPressed: () async {
                    context.push(AppRoutePath.SIGNOUT);
                  },
                  label: "회원탈퇴",
                  underline: false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatPhone(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length == 11) {
      return '${digits.substring(0, 3)}-${digits.substring(3, 7)}-${digits.substring(7)}';
    }
    return phone;
  }
}
