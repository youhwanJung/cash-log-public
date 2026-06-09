// app_avatar.dart

import 'dart:io';

import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

enum AppAvatarType { placeholder, custom, add }
enum AppAvatarSize {lg, md, sm }

class AppAvatar extends StatelessWidget {
  final AppAvatarType type;
  final AppAvatarSize size;
  final String? imageUrl;
  final VoidCallback? onPressed;
  final bool showDeleteButton;
  final VoidCallback? onDelete;
  final bool isOnline;
  final Widget? bottomRightIcon;
  final File? image;

  const AppAvatar({
    super.key,
    this.type = AppAvatarType.placeholder,
    this.size = AppAvatarSize.md,
    this.imageUrl,
    this.onPressed,
    this.showDeleteButton = false,
    this.onDelete,
    this.isOnline = false,
    this.bottomRightIcon,
    this.image,
  });

  double get _diameter {
    switch (size) {
      case AppAvatarSize.lg: return 64.0;
      case AppAvatarSize.md: return 44.0;
      case AppAvatarSize.sm: return 24.0;
    }
  }

  double get _iconSize {
    switch (size) {
      case AppAvatarSize.lg: return 34.91;
      case AppAvatarSize.md: return AppIconSize.icon24;
      case AppAvatarSize.sm: return AppIconSize.icon16;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return GestureDetector(
      onTap: onPressed,
      child: SizedBox(
        width: _diameter,
        height: _diameter,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            _buildAvatar(colors),
            if (showDeleteButton)
              Positioned(
                top: 0,
                right: 0,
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
            if (isOnline)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 13,
                  height: 13,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.accentColors.green,
                    border: Border.all(
                      color: colors.backgroundColors.normal,
                      width: 2,
                    ),
                  ),
                ),
              ),

            if (bottomRightIcon != null)
              Positioned(
                bottom: 0,
                right: 0,
                child: bottomRightIcon!,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(AppColorScheme colors) {
    if (image != null || imageUrl != null) return _buildCustom(colors);

    switch (type) {
      case AppAvatarType.placeholder:
        return _buildPlaceholder(colors);
      case AppAvatarType.custom:
        return _buildPlaceholder(colors);
      case AppAvatarType.add:
        return _buildAdd(colors);
    }
  }

  Widget _buildPlaceholder(AppColorScheme colors) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colors.surfaceColors.neutralSubtler,
      ),
      child: Center(
        child: Icon(
          FluentIcons.person_24_filled,
          size: _iconSize,
          color: colors.forgroundColors.iconPlaceholder,
        ),
      ),
    );
  }

  Widget _buildCustom(AppColorScheme colors) {
    final imageProvider = image != null
        ? FileImage(image!) as ImageProvider
        : imageUrl != null
        ? NetworkImage(imageUrl!) as ImageProvider
        : null;

    if (imageProvider == null) return _buildPlaceholder(colors);

    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colors.surfaceColors.neutralSubtlest,
        image: DecorationImage(
          image: imageProvider,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildAdd(AppColorScheme colors) {
    return Container(
      width: _diameter,
      height: _diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colors.buttonColors.addFill,
      ),
      child: CustomPaint(
        painter: _DashedCirclePainter(
          color: colors.borderColors.neutralStrong,
        ),
        child: Center(
          child: Icon(
            FluentIcons.add_24_regular,
            size: _iconSize,
            color: colors.forgroundColors.iconPlaceholder,
          ),
        ),
      ),
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double gapLength;

  const _DashedCirclePainter({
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

    final radius = (size.width - strokeWidth) / 2;
    final center = Offset(size.width / 2, size.height / 2);
    final circumference = 2 * 3.141592653589793 * radius;
    final dashCount = (circumference / (dashLength + gapLength)).floor();
    final actualDashAngle = (dashLength / circumference) * 2 * 3.141592653589793;
    final actualGapAngle = (gapLength / circumference) * 2 * 3.141592653589793;

    double startAngle = -3.141592653589793 / 2;
    for (int i = 0; i < dashCount; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        actualDashAngle,
        false,
        paint,
      );
      startAngle += actualDashAngle + actualGapAngle;
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter oldDelegate) =>
      oldDelegate.color != color;
}