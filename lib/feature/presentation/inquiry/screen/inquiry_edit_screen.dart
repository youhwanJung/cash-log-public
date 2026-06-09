// notification_screen.dart

import 'dart:io';

import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_menu_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/dialog/app_dialog.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/common_widget/image_upload/app_image_upload.dart';
import 'package:cash_log_app/core/common_widget/menu_list_item/app_menu_list_item.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/common_widget/title/app_page_title.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/saved_inquiry_response_dto.dart';
import 'package:cash_log_app/feature/presentation/inquiry/inquiry_view_model.dart';
import 'package:cash_log_app/feature/presentation/inquiry/screen/inquiry_skeleton_screen.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class InquiryEditScreen extends StatefulWidget {
  final SavedInquiryResponseDto item;

  const InquiryEditScreen({super.key, required this.item});

  @override
  State<InquiryEditScreen> createState() => _InquiryEditScreenState();
}

class _InquiryEditScreenState extends State<InquiryEditScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  bool _isInitializing = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      context.read<InquiryViewModel>().addListener(_onViewModelChanged);
      await context.read<InquiryViewModel>().initInquiryEditScreen(widget.item);

      _titleController.text = widget.item.title;
      _contentController.text = widget.item.content;

      if (mounted) {
        setState(() => _isInitializing = false);
      }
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
    _titleController.dispose();
    _contentController.dispose();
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
      body: _isInitializing
          ? const InquirySkeletonScreen()
          : GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: SingleChildScrollView(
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
                          '1:1 문의',
                          style: AppTypography.h1.copyWith(
                            color: colors.forgroundColors.neutral,
                          ),
                        ),
                        subText: '담당자가 내용을 확인하고 친절히 안내해 드릴게요.',
                      ),
                      SizedBox(
                        height: AppSpacing.s28,
                      ),
                      AppTextInput(
                        label: Text(
                          '제목',
                          style: AppTypography.label2Medium.copyWith(
                            color: colors.forgroundColors.neutral,
                          ),
                        ),
                        controller: _titleController,
                        readOnly: false,
                        hint: '제목 입력',
                        onChanged: vm.onTitleChanged,
                        enabled: true,
                      ),
                      SizedBox(
                        height: AppSpacing.s20,
                      ),
                      AppTextInput(
                        label: Text(
                          '내용',
                          style: AppTypography.label2Medium.copyWith(
                            color: colors.forgroundColors.neutral,
                          ),
                        ),
                        height: 200,
                        controller: _contentController,
                        readOnly: false,
                        hint: '내용 입력',
                        onChanged: vm.onContentChanged,
                        enabled: true,
                      ),
                      SizedBox(
                        height: AppSpacing.s20,
                      ),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '이미지 첨부 ',
                              style: AppTypography.label2Medium.copyWith(
                                color: colors.forgroundColors.neutralSubtle,
                              ),
                            ),
                            TextSpan(
                              text: '(선택)',
                              style: AppTypography.label2Regular.copyWith(
                                color: colors.forgroundColors.neutralSubtler,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: AppSpacing.s6),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            AppImageUpload(onTap: () {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                FocusScope.of(context).unfocus();
                              });
                              AppMenuBottomSheet.show(
                                context: context,
                                title: '이미지 업로드',
                                items: [
                                  AppMenuListItem(
                                    label: '촬영하기',
                                    leadingIcon:
                                        FluentIcons.scan_camera_24_regular,
                                    showTrailing: true,
                                  ),
                                  AppMenuListItem(
                                    label: '갤러리에서 가져오기',
                                    leadingIcon: FluentIcons.image_24_regular,
                                    showTrailing: true,
                                  ),
                                ],
                                onItemTap: (item) async {
                                  Navigator.pop(context);
                                  WidgetsBinding.instance
                                      .addPostFrameCallback((_) {
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                  });
                                  File? imageFile;
                                  if (item == '촬영하기') {
                                    imageFile = await vm.pickImageFromCamera();
                                    if (imageFile == null) return;
                                    vm.addImage(imageFile);
                                  } else if (item == '갤러리에서 가져오기') {
                                    imageFile = await vm.pickImageFromGallery();
                                    if (imageFile == null) return;
                                    vm.addImage(imageFile);
                                  }
                                  if (!context.mounted) return;
                                  WidgetsBinding.instance
                                      .addPostFrameCallback((_) {
                                    FocusManager.instance.primaryFocus
                                        ?.unfocus();
                                  });
                                },
                              );
                            }),
                            SizedBox(
                              width: 10,
                            ),
                            ...List.generate(vm.images.length, (index) {
                              return Padding(
                                padding:
                                    const EdgeInsets.only(right: AppSpacing.s8),
                                child: AppImageUpload(
                                  image: vm.images[index],
                                  onDelete: () => vm.removeImage(index),
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: AppSpacing.s8,
                      ),
                      Text(
                        "최대 10MB 이하의 이미지 파일만 업로드 가능합니다. (JPG, PNG, GIF)",
                        style: AppTypography.c2Regular.copyWith(
                            color: colors.forgroundColors.neutralSubtlest),
                      )
                    ],
                  ),
                ),
              ),
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.s20),
          child: AppButton(
            isLoading: vm.isSavedInquiry,
            isFullWidth: true,
            type: AppButtonType.primary,
            size: ButtonSize.lg,
            label: '수장',
            onPressed: vm.isSubmitEnabled
                ? () async {
                    final success = await vm.editInquiry(widget.item.id);
                    if (success && context.mounted) {
                      context.pop();
                    }
                  }
                : null,
          ),
        ),
      ),
    );
  }
}
