import 'package:cash_log_app/core/theme/colors/app_colors.dart';
import 'package:flutter/cupertino.dart';

class CornerPainter extends CustomPainter {
  final String corner;

  CornerPainter({required this.corner});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.common100
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const lineLength = 16.0;
    final centerX = size.width / 2;
    final centerY = size.height / 2;

    switch (corner) {
      case 'topLeft':
      // 가로선
        canvas.drawLine(
          Offset(centerX - lineLength / 2, centerY - lineLength / 2),
          Offset(centerX + lineLength / 2, centerY - lineLength / 2),
          paint,
        );
        // 세로선
        canvas.drawLine(
          Offset(centerX - lineLength / 2, centerY - lineLength / 2),
          Offset(centerX - lineLength / 2, centerY + lineLength / 2),
          paint,
        );
        break;

      case 'topRight':
      // 가로선
        canvas.drawLine(
          Offset(centerX - lineLength / 2, centerY - lineLength / 2),
          Offset(centerX + lineLength / 2, centerY - lineLength / 2),
          paint,
        );
        // 세로선
        canvas.drawLine(
          Offset(centerX + lineLength / 2, centerY - lineLength / 2),
          Offset(centerX + lineLength / 2, centerY + lineLength / 2),
          paint,
        );
        break;

      case 'bottomLeft':
      // 가로선
        canvas.drawLine(
          Offset(centerX - lineLength / 2, centerY + lineLength / 2),
          Offset(centerX + lineLength / 2, centerY + lineLength / 2),
          paint,
        );
        // 세로선
        canvas.drawLine(
          Offset(centerX - lineLength / 2, centerY - lineLength / 2),
          Offset(centerX - lineLength / 2, centerY + lineLength / 2),
          paint,
        );
        break;

      case 'bottomRight':
      // 가로선
        canvas.drawLine(
          Offset(centerX - lineLength / 2, centerY + lineLength / 2),
          Offset(centerX + lineLength / 2, centerY + lineLength / 2),
          paint,
        );
        // 세로선
        canvas.drawLine(
          Offset(centerX + lineLength / 2, centerY - lineLength / 2),
          Offset(centerX + lineLength / 2, centerY + lineLength / 2),
          paint,
        );
        break;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}