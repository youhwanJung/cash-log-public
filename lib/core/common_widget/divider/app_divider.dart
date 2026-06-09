import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:flutter/material.dart';

enum DividerType { default_, strong, inverse, section }
enum DividerDirection { horizontal, vertical }

class AppDivider extends StatelessWidget {
  final DividerType type;
  final DividerDirection direction;
  final double? height;
  final bool dashed; // 추가

  const AppDivider({
    super.key,
    this.type = DividerType.default_,
    this.direction = DividerDirection.horizontal,
    this.height,
    this.dashed = false, // 추가
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    final color = switch (type) {
      DividerType.default_ => colors.borderColors.neutral,
      DividerType.strong   => colors.borderColors.neutralStrong,
      DividerType.inverse  => colors.borderColors.inverseStatic,
      DividerType.section  => colors.borderColors.neutralSubtle,
    };

    final thickness = switch (type) {
      DividerType.section => 6.0,
      _                   => 1.0,
    };

    if (dashed) {
      return CustomPaint(
        size: direction == DividerDirection.horizontal
            ? Size(double.infinity, thickness)
            : Size(thickness, height ?? double.infinity),
        painter: _DashedDividerPainter(
          color: color,
          thickness: thickness,
          direction: direction,
        ),
      );
    }

    return direction == DividerDirection.horizontal
        ? Container(height: thickness, color: color)
        : Container(width: thickness, height: height, color: color);
  }
}

class _DashedDividerPainter extends CustomPainter {
  final Color color;
  final double thickness;
  final DividerDirection direction;

  _DashedDividerPainter({
    required this.color,
    required this.thickness,
    required this.direction,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness;

    const dashLength = 4.0;
    const gapLength = 4.0;

    double start = 0;
    final end = direction == DividerDirection.horizontal ? size.width : size.height;

    while (start < end) {
      final dashEnd = (start + dashLength).clamp(0.0, end);
      if (direction == DividerDirection.horizontal) {
        canvas.drawLine(Offset(start, 0), Offset(dashEnd, 0), paint);
      } else {
        canvas.drawLine(Offset(0, start), Offset(0, dashEnd), paint);
      }
      start += dashLength + gapLength;
    }
  }

  @override
  bool shouldRepaint(_DashedDividerPainter old) =>
      old.color != color || old.thickness != thickness;
}