// notification_screen.dart

import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/list/app_list_item.dart';
import 'package:cash_log_app/core/common_widget/notification_list/notification_item.dart';
import 'package:cash_log_app/core/common_widget/title/app_page_title.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_response_dto.dart';
import 'package:cash_log_app/feature/presentation/announcement/announcement_view_model.dart';
import 'package:cash_log_app/feature/presentation/inquiry/inquiry_view_model.dart';
import 'package:cash_log_app/feature/presentation/notification/notification_view_model.dart';
import 'package:cash_log_app/feature/presentation/notification/skeleton/notification_screen_skeleton.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class InquiryFromScreen extends StatefulWidget {
  const InquiryFromScreen({super.key});

  @override
  State<InquiryFromScreen> createState() => _InquiryFromScreenState();
}

class _InquiryFromScreenState extends State<InquiryFromScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      context.read<InquiryViewModel>().addListener(_onViewModelChanged);
      // await context.read<NotificationViewModel>().init();
    });
  }

  void _onViewModelChanged() {
    final vm = context.read<InquiryViewModel>();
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
    final vm = context.watch<InquiryViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
        backgroundColor: colors.backgroundColors.normal,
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
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.only(
              top: AppSpacing.s8,
              left: AppSpacing.s20,
              right: AppSpacing.s20,
              bottom: AppSpacing.s20,
            ),
            color: colors.backgroundColors.normal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppPageTitle(
                  title: Text(
                    '무엇을 도와드릴까요?',
                    style: AppTypography.h1.copyWith(
                      color: colors.forgroundColors.neutral,
                    ),
                  ),
                  subText: '궁금한 점이나 불편한 사항을 남겨주세요.\n운영시간 내에 최대한 빠르게 답변해드리겠습니다.',
                ),
                SizedBox(
                  height: AppSpacing.s28,
                ),
                GestureDetector(
                  onTap: () {
                    context.push(AppRoutePath.INQUIRY_INPUT);
                  },
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.only(
                        top: AppSpacing.s20,
                        left: AppSpacing.s16,
                        right: AppSpacing.s16,
                        bottom: AppSpacing.s20
                    ),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.r8),
                        border: Border.all(
                            color: colors.borderColors.neutral,
                            width: 1
                        )
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          'assets/svg/fluent-chat-help-24-filled.svg',
                          width: 16.67,
                          height: 16.67,
                        ),
                        SizedBox(width: AppSpacing.s8),
                        Text(
                          "1:1 문의",
                          style: AppTypography.label1Medium.copyWith(
                              color: colors.forgroundColors.neutral
                          ),
                        ),
                        Spacer(),
                        Icon(
                          FluentIcons.chevron_right_24_regular,
                          color: colors.forgroundColors.neutralSubtler,
                          size: AppIconSize.icon16,
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.s8,),
                GestureDetector(
                  onTap: () {
                    context.push(AppRoutePath.INQUIRY_LIST);
                  },
                  child:  Container(
                    width: double.infinity,
                    padding: EdgeInsets.only(
                        top: AppSpacing.s20,
                        left: AppSpacing.s16,
                        right: AppSpacing.s16,
                        bottom: AppSpacing.s20
                    ),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadius.r8),
                        border: Border.all(
                            color: colors.borderColors.neutral,
                            width: 1
                        )
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          'assets/svg/fluent-chat-multiple-24-filled.svg',
                          width: 16.67,
                          height: 16.67,
                        ),
                        SizedBox(width: AppSpacing.s8),
                        Text(
                          "문의 내역",
                          style: AppTypography.label1Medium.copyWith(
                              color: colors.forgroundColors.neutral
                          ),
                        ),
                        Spacer(),
                        Icon(
                          FluentIcons.chevron_right_24_regular,
                          color: colors.forgroundColors.neutralSubtler,
                          size: AppIconSize.icon16,
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        )
    );
  }
}