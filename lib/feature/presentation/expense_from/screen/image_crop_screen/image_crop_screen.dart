import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/colors/app_colors.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/image_crop_screen/image_crop_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/image_crop_screen/widget/image_crop_box.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ImageCropScreen extends StatefulWidget {
  const ImageCropScreen({super.key});

  @override
  State<ImageCropScreen> createState() => _ImageCropScreenState();
}

class _ImageCropScreenState extends State<ImageCropScreen> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ImageCropViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
      backgroundColor: AppColors.common100,
      body: Stack(
        children: [
          vm.imageFile == null
              ? const Center(
            child: CircularProgressIndicator(),
          )
              : Padding(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 56,
              bottom: MediaQuery.of(context).padding.bottom + 80,
            ),
            child: ImageCropBox(imageFile: vm.imageFile!),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: AppSpacing.s12,
                    right: AppSpacing.s12,
                    bottom: AppSpacing.s8,
                    left: AppSpacing.s12,
                  ),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: AppGhostIcon(
                      onPressed: () => context.pop(),
                      type: AppGhostIconType.secondary,
                      size: AppGhostIconSize.lg,
                      isLoading: false,
                      icon: FluentIcons.chevron_left_24_regular,
                      textColor: colors.forgroundColors.inverseStatic,
                    ),
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(
                    left: AppSpacing.s20,
                    right: AppSpacing.s20,
                    top: AppSpacing.s12,
                    bottom: AppSpacing.s12,
                  ),
                  child: AppButton(
                    onPressed: () async {
                      final croppedFile = await vm.cropImage();
                      if (croppedFile != null) {
                        context.pop(croppedFile);
                      }
                    },
                    isLoading: vm.isProcessing,
                    type: AppButtonType.primary,
                    size: ButtonSize.xl,
                    isFullWidth: true,
                    label: '다음',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
