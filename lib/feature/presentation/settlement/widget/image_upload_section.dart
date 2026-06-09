import 'dart:io';
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_menu_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/image_upload/app_image_upload.dart';
import 'package:cash_log_app/core/common_widget/menu_list_item/app_menu_list_item.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_edit_screen/settlement_edit_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ImageUploadSection extends StatelessWidget {
  const ImageUploadSection({super.key});

  @override
  Widget build(BuildContext context) {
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
        Selector<SettlementEditViewModel, (List<String>, List<File>, bool)>(
          selector: (_, vm) => (vm.initialImageUrls, vm.images, vm.hasSettledMembers),
          builder: (context, data, _) {
            final (initialUrls, images, hasSettledMembers) = data;

            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.s16,
                        vertical: 1,
                    ),
                    child: AppImageUpload(
                      onTap: () => AppMenuBottomSheet.show(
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
                          final vm = context.read<SettlementEditViewModel>();
                          Navigator.pop(context);
                          FocusManager.instance.primaryFocus?.unfocus();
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
                          if (croppedFile != null) vm.addCroppedImage(croppedFile);

                          if (!context.mounted) return;
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          });
                        },
                      ).then((_) {
                        FocusManager.instance.primaryFocus?.unfocus();
                      }),
                    ),
                  ),
                  ...List.generate(images.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.s8),
                      child: AppImageUpload(
                        image: images[index],
                        onDelete: () => context.read<SettlementEditViewModel>().removeImage(index),
                      ),
                    );
                  }),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}