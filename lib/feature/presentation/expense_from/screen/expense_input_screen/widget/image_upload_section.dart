import 'dart:io';
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_custom_fixed_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_menu_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/image_upload/app_image_upload.dart';
import 'package:cash_log_app/core/common_widget/menu_list_item/app_menu_list_item.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_from_screen/expense_from_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/expense_input_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/widget/friend_select_bottom_sheet_content.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ImageUploadSection extends StatelessWidget {
  const ImageUploadSection({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ExpenseInputViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
          child: Text(
            "영수증 이미지",
            style: AppTypography.label2Medium.copyWith(
              color: colors.forgroundColors.neutralSubtle,
            ),
          ),
        ),
        SizedBox(height: AppSpacing.s6),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
                child: AppImageUpload(
                  onTap: () {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      FocusScope.of(context).unfocus();
                    });
                    AppMenuBottomSheet.show(
                      context: context,
                      title: '이미지 업로드',
                      items: [
                        AppMenuListItem(
                          label: '촬영하기',
                          leadingIcon: FluentIcons.scan_camera_24_regular,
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
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        });
                        File? imageFile;
                        if (item == '촬영하기') {
                          imageFile = await vm.pickImageFromCamera();
                        } else if (item == '갤러리에서 가져오기') {
                          imageFile = await vm.pickImageFromGallery();
                        }
                        if (imageFile == null) return;
                        if (!context.mounted) return;
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        });

                        final croppedFile = await context.push<File>(
                          AppRoutePath.IMAGE_CROP,
                          extra: imageFile,
                        );
                        if (croppedFile != null) vm.addCroppedImage(
                            croppedFile);

                        if (!context.mounted) return;
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        });
                        if (vm.expenseType == ExpenseType.settlement && vm.selectedFriendUuids.isEmpty) {
                          vm.initTempFriendSelection();
                          final scrollController = ScrollController();
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            FocusScope.of(context).unfocus();
                            AppCustomFixedBottomSheet.show(
                              isDismissible: false,
                              enableDrag: false,
                              scrollController: scrollController,
                              context: context,
                              title: '친구 선택',
                              buttonLabel: '선택',
                              onPressed: () {
                                vm.confirmFriendSelection();
                                Navigator.pop(context);
                              },
                              child: ChangeNotifierProvider.value(
                                value: vm,
                                child: FriendSelectBottomSheetContent(
                                  scrollController: scrollController,
                                ),
                              ),
                            ).then((_) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                FocusManager.instance.primaryFocus?.unfocus();
                                scrollController.dispose();
                              });
                            });
                          });
                        }
                      },
                    );
                  }
                ),
              ),
              ...List.generate(vm.images.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.s8),
                  child: AppImageUpload(
                    image: vm.images[index],
                    onDelete: () => vm.removeImage(index),
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}