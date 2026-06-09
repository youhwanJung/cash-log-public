import 'package:cash_log_app/core/theme/colors/app_colors.dart';
import 'package:flutter/cupertino.dart';

class OverlayPainter extends CustomPainter {
  final Rect boxRect;

  OverlayPainter({required this.boxRect});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.neutralLight70.withValues(alpha: 0.7);

    // 전체 영역 경로
    final outerPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height));

    // 박스 영역 경로
    final innerPath = Path()
      ..addRect(boxRect);

    // 전체에서 박스를 뺀 영역 그리기
    final overlayPath = Path.combine(
      PathOperation.difference,
      outerPath,
      innerPath,
    );

    canvas.drawPath(overlayPath, paint);
  }

  @override
  bool shouldRepaint(OverlayPainter oldDelegate) {
    return oldDelegate.boxRect != boxRect;
  }
}