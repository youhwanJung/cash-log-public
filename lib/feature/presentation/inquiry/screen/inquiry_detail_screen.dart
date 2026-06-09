// notification_screen.dart

import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/image_upload/app_image_upload.dart';
import 'package:cash_log_app/core/common_widget/label/app_label.dart';
import 'package:cash_log_app/core/common_widget/list/app_list_item.dart';
import 'package:cash_log_app/core/common_widget/notification_list/notification_item.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/saved_inquiry_response_dto.dart';
import 'package:cash_log_app/feature/presentation/announcement/announcement_view_model.dart';
import 'package:cash_log_app/feature/presentation/inquiry/inquiry_view_model.dart';
import 'package:cash_log_app/feature/presentation/inquiry/screen/inquiry_skeleton_screen.dart';
import 'package:cash_log_app/feature/presentation/notification/notification_view_model.dart';
import 'package:cash_log_app/feature/presentation/notification/skeleton/notification_screen_skeleton.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class InquiryDetailScreen extends StatefulWidget {
  final SavedInquiryResponseDto item;

  const InquiryDetailScreen({
    super.key,
    required this.item
  });

  @override
  State<InquiryDetailScreen> createState() =>
      _InquiryDetailScreenState();
}

class _InquiryDetailScreenState extends State<InquiryDetailScreen> {
  bool get isPending => _item?.status == 'PENDING'; // widget.item 대신 _item 사용
  SavedInquiryResponseDto? _item;
  bool _isInitializing = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      context.read<InquiryViewModel>().addListener(_onViewModelChanged);
      await _loadDetail();
    });
  }

  Future<void> _loadDetail() async {
    setState(() => _isInitializing = true);
    final result = await context.read<InquiryViewModel>().getInquiryDetail(widget.item.id);
    if (mounted) {
      setState(() {
        _item = result ?? widget.item;
        _isInitializing = false;
      });
    }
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
      body: _isInitializing
          ? const InquirySkeletonScreen()
          : _buildBody(vm, colors),
    );
  }

  Widget _buildBody(InquiryViewModel vm, AppColorScheme colors) {
    final item = _item!;

    return SingleChildScrollView(
      child: Container(
        // ... 기존 body 그대로, widget.item -> item 으로 교체
        constraints: BoxConstraints(minWidth: 0),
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
            IntrinsicWidth(
              child: AppLabel(
                size: AppLabelSize.sm,
                label: isPending ? '미답변' : '답변완료',
                color: isPending ? AppLabelColor.red : AppLabelColor.blue,
              ),
            ),
            SizedBox(height: AppSpacing.s8),
            Text(
              item.title,
              style: AppTypography.h4Medium
                  .copyWith(color: colors.forgroundColors.neutral),
            ),
            SizedBox(height: AppSpacing.s4),
            Text(
              item.createdAt.substring(0, 16).replaceAll('T', ' '),
              style: AppTypography.c2Regular
                  .copyWith(color: colors.forgroundColors.neutralSubtler),
            ),
            SizedBox(height: AppSpacing.s16),
            AppDivider(direction: DividerDirection.horizontal, height: 1),
            SizedBox(height: AppSpacing.s20),
            Text(
              "문의 내용",
              style: AppTypography.b2Medium
                  .copyWith(color: colors.forgroundColors.neutral),
            ),
            SizedBox(height: AppSpacing.s12),
            Text(
              item.content,
              style: AppTypography.b2Regular
                  .copyWith(color: colors.forgroundColors.neutralSubtle),
            ),
            SizedBox(height: AppSpacing.s8),
            if (item.inquiryImages != null && item.inquiryImages!.isNotEmpty) ...[
              Row(
                children: List.generate(item.inquiryImages!.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.s8),
                    child: AppImageUpload(
                      showDeleteButton: false,
                      imageUrl: item.inquiryImages?[index].imageUrl,
                    ),
                  );
                }),
              ),
            ],
            if (!isPending) ...[
              SizedBox(height: AppSpacing.s20),
              AppDivider(
                type: DividerType.strong,
                dashed: true,
                direction: DividerDirection.horizontal,
              ),
              SizedBox(height: AppSpacing.s20),
              Text(
                "답변 내용",
                style: AppTypography.b2Medium
                    .copyWith(color: colors.forgroundColors.neutral),
              ),
              SizedBox(height: AppSpacing.s12),
              Html(
                data: item.answer ?? '',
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
            ],
            SizedBox(height: AppSpacing.s20),
            AppDivider(direction: DividerDirection.horizontal, height: 1),
            SizedBox(height: AppSpacing.s16),
            Row(
              children: [
                AppButton(
                  type: AppButtonType.tertiary,
                  size: ButtonSize.md,
                  label: "목록",
                  onPressed: () => context.pop(),
                ),
                if (isPending) ...[
                  Spacer(),
                  AppButton(
                    type: AppButtonType.tertiary,
                    size: ButtonSize.md,
                    label: "수정",
                    onPressed: () async {
                      await context.push(
                        AppRoutePath.INQUIRY_EDIT,
                        extra: item,
                      );
                      await _loadDetail();
                    },
                  ),
                  SizedBox(width: AppSpacing.s6),
                  AppButton(
                    type: AppButtonType.negative,
                    size: ButtonSize.md,
                    label: "삭제",
                    onPressed: () async {
                      var result = await vm.deleteInquiry(item.id);
                      if (!result) return;
                      context.pop();
                    },
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
