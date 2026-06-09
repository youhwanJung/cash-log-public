// notification_screen.dart

import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/label/app_label.dart';
import 'package:cash_log_app/core/common_widget/list/app_list_item.dart';
import 'package:cash_log_app/core/common_widget/notification_list/notification_item.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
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
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class InquiryListScreen extends StatefulWidget {
  const InquiryListScreen({super.key});

  @override
  State<InquiryListScreen> createState() => _InquiryListScreenState();
}

class _InquiryListScreenState extends State<InquiryListScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      context.read<InquiryViewModel>().addListener(_onViewModelChanged);
      await context.read<InquiryViewModel>().getInquiryList();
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
          centerWidget: Text(
            "문의 내역",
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
        body: vm.isGetInquiryListLoading
            ? const NotificationScreenSkeleton()
            : vm.inquiryItemList == null || vm.inquiryItemList!.isEmpty
            ? SizedBox.expand(
          child: Center(
            child: Text(
              '문의 내역이 없어요',
              style: AppTypography.label1Medium.copyWith(
                color: colors.forgroundColors.neutralSubtler,
              ),
            ),
          ),
        )
            : SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.only(
              top: AppSpacing.s8,
              left: AppSpacing.s20,
              right: AppSpacing.s20,
              bottom: AppSpacing.s20,
            ),
            color: colors.backgroundColors.normal,
            child: Column(
              children: vm.inquiryItemList!.map((item) {
                return AppListItem(
                  label: item.title,
                  subTexts: [item.createdAt.substring(0, 16).replaceAll('T', ' ')],
                  onPressed: () async {
                    var result = await vm.getInquiryDetail(item.id);
                    if(result == null) return;
                    await context.push(AppRoutePath.INQUIRY_DETAIL, extra: result);
                    if (context.mounted) {
                      await vm.getInquiryList();
                    }
                  },
                  trailingWidget: AppLabel(
                    size: AppLabelSize.sm,
                    label: item.status == 'PENDING' ? '답변대기' : '답변완료',
                    color: item.status == 'PENDING' ? AppLabelColor.red : AppLabelColor.blue,
                  ),
                );
              }).toList(),
            ),
          ),
        )
    );
  }
}