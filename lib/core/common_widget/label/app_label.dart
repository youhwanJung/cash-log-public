// core/common_widget/label/app_label.dart
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

enum AppLabelSize { md, sm }
enum AppLabelColor { red, orange, blue, teal, indigo, green }

class AppLabel extends StatelessWidget {
  final String label;
  final AppLabelSize size;
  final AppLabelColor color;
  final double? width;

  const AppLabel({
    super.key,
    required this.label,
    this.size = AppLabelSize.md,
    this.color = AppLabelColor.blue,
    this.width
  });

  (Color bg, Color text) _colors(AppColorScheme colors) {
    return switch (color) {
      AppLabelColor.red    => (colors.accentColors.redSubtle,    colors.accentColors.red),
      AppLabelColor.orange => (colors.accentColors.orangeSubtle, colors.accentColors.orange),
      AppLabelColor.blue   => (colors.accentColors.blueSubtle,   colors.accentColors.blue),
      AppLabelColor.teal   => (colors.accentColors.tealSubtle,   colors.accentColors.teal),
      AppLabelColor.indigo => (colors.accentColors.indigoSubtle, colors.accentColors.indigo),
      AppLabelColor.green  => (colors.accentColors.greenSubtle,  colors.accentColors.green),
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final (bgColor, textColor) = _colors(colors);
    final isMd = size == AppLabelSize.md;

    return Container(
      width: width,
      height: isMd ? 22 : 18,
      padding: EdgeInsets.symmetric(
        horizontal: isMd ? AppSpacing.s8 : AppSpacing.s6,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadius.r6),
      ),
      child: Center(
        child: Text(
          label,
          style: (isMd ? AppTypography.label3Medium : AppTypography.label4Medium)
              .copyWith(color: textColor),
        ),
      )
    );
  }
}