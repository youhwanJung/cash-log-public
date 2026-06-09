// app_image_upload.dart

import 'dart:io';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

class AppImageUpload extends StatelessWidget {
  final File? image;
  final String? imageUrl;
  final bool showDeleteButton;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  static const double _size = 72;

  const AppImageUpload({
    super.key,
    this.image,
    this.imageUrl,
    this.showDeleteButton = true,
    this.onTap,
    this.onDelete,
  });

  bool get _hasImage => image != null || (imageUrl != null && imageUrl!.isNotEmpty);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    return _hasImage ? _buildPlaceholder(colors) : _buildAddButton(colors);
  }

  Widget _buildAddButton(AppColorScheme colors) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: _size,
        height: _size,
        child: CustomPaint(
          painter: _DashedBorderPainter(color: colors.borderColors.neutralStrong),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.r6),
              color: colors.buttonColors.addFill,
            ),
            child: Center(
              child: Icon(
                FluentIcons.add_24_regular,
                size: AppIconSize.icon24,
                color: colors.forgroundColors.iconPlaceholder,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder(AppColorScheme colors) {
    final ImageProvider imageProvider = image != null
        ? FileImage(image!)
        : NetworkImage(imageUrl!) as ImageProvider;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: _size,
          height: _size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.r6),
            color: colors.surfaceColors.neutralSubtlest,
            border: Border.all(
              color: colors.borderColors.neutralStrong,
              width: 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.r6),
            child: Image(
              image: imageProvider,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: colors.surfaceColors.neutralSubtlest,
                  child: Center(
                    child: Icon(
                      FluentIcons.image_24_regular,
                      size: AppIconSize.icon24,
                      color: colors.forgroundColors.iconPlaceholder,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        if (showDeleteButton)
          Positioned(
            top: 6,
            right: 6,
            child: GestureDetector(
              onTap: onDelete,
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.surfaceColors.neutralSubtle,
                ),
                child: Center(
                  child: Icon(
                    FluentIcons.dismiss_24_regular,
                    size: AppIconSize.icon10,
                    color: colors.forgroundColors.inverseStatic,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double gapLength;

  const _DashedBorderPainter({
    required this.color,
    this.strokeWidth = 1.0,
    this.dashLength = 6.0,
    this.gapLength = 4.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    const radius = AppRadius.r6;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(radius),
      ));

    final pathMetrics = path.computeMetrics();
    for (final metric in pathMetrics) {
      double distance = 0;
      while (distance < metric.length) {
        canvas.drawPath(
          metric.extractPath(distance, distance + dashLength),
          paint,
        );
        distance += dashLength + gapLength;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color;
}