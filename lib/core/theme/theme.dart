import 'package:cash_log_app/core/theme/colors/app_colors.dart';
import 'package:cash_log_app/core/theme/typograhy/app_font_family.dart';
import 'package:flutter/material.dart';
import 'colors/light_color_scheme.dart';
import 'colors/dark_color_scheme.dart';

class AppTheme {

  /// Light Theme
  static ThemeData get lightTheme => ThemeData(
    fontFamily: AppFontFamily.pretendard,
    brightness: Brightness.light,
    extensions: const [lightColorScheme],
  );

  /// Dark Theme
  static ThemeData get darkTheme => ThemeData(
    fontFamily: AppFontFamily.pretendard,
    brightness: Brightness.dark,
    extensions: const [darkColorScheme],
    colorScheme: ColorScheme.dark(
      surfaceTint: Colors.transparent,
      surface: AppColors.neutralDark5,      // backgroundColors.normal이랑 맞추기
      onSurface: AppColors.neutralDark95,
    ),
  );
}