// notification_screen.dart

import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/list/app_list_item.dart';
import 'package:cash_log_app/core/common_widget/notification_list/notification_item.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_detail_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_response_dto.dart';
import 'package:cash_log_app/feature/presentation/announcement/announcement_view_model.dart';
import 'package:cash_log_app/feature/presentation/notification/notification_view_model.dart';
import 'package:cash_log_app/feature/presentation/notification/skeleton/notification_screen_skeleton.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AnnouncementDetailScreen extends StatefulWidget {
  final AnnouncementDetailResponseDto item;

  const AnnouncementDetailScreen({super.key, required this.item});

  @override
  State<AnnouncementDetailScreen> createState() =>
      _AnnouncementDetailScreenState();
}

class _AnnouncementDetailScreenState extends State<AnnouncementDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      context.read<AnnouncementViewModel>().addListener(_onViewModelChanged);
    });
  }

  void _onViewModelChanged() {
    final vm = context.read<AnnouncementViewModel>();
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
    final vm = context.watch<AnnouncementViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
        backgroundColor: colors.backgroundColors.normal,
        appBar: CommonAppBar(
          type: AppBarType.subIcon,
          centerWidget: Text(
            "공지사항",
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
        body: SingleChildScrollView(
          child: Container(
            width: double.infinity,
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
                Text(
                  widget.item.title,
                  style: AppTypography.h4Medium
                      .copyWith(color: colors.forgroundColors.neutral),
                ),
                SizedBox(
                  height: AppSpacing.s4,
                ),
                Text(
                  widget.item.createdAt.substring(0, 16).replaceAll('T', ' ') ?? "",
                  style: AppTypography.c2Regular
                      .copyWith(color: colors.forgroundColors.neutralSubtler),
                ),
                SizedBox(
                  height: AppSpacing.s16,
                ),
                AppDivider(
                  direction: DividerDirection.horizontal,
                  height: 1,
                ),
                SizedBox(
                  height: AppSpacing.s20,
                ),
                Html(
                  data: widget.item.content ?? '',
                  style: {
                    "*": Style(
                      color: colors.forgroundColors.neutralSubtle,
                      backgroundColor: Colors.transparent,
                    ),
                    "h1,h2,h3,h4,h5,h6,b,strong": Style(
                      color: colors.forgroundColors.neutral,
                    ),
                    "body": Style(
                      margin: Margins.zero,
                      padding: HtmlPaddings.zero,
                    ),
                  },
                ),
                SizedBox(
                  height: AppSpacing.s20,
                ),
                AppDivider(
                  direction: DividerDirection.horizontal,
                  height: 1,
                ),
                SizedBox(
                  height: AppSpacing.s10,
                ),
                AppButton(
                  type: AppButtonType.tertiary,
                  size: ButtonSize.md,
                  label: "목록",
                  onPressed: () {
                    context.pop();
                  },
                )
              ],
            ),
          ),
        ));
  }
}
