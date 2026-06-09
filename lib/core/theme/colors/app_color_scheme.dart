import 'package:cash_log_app/core/theme/colors/semantic/accent_colors.dart';
import 'package:cash_log_app/core/theme/colors/semantic/background_colors.dart';
import 'package:cash_log_app/core/theme/colors/semantic/border_colors.dart';
import 'package:cash_log_app/core/theme/colors/semantic/button_colors.dart';
import 'package:cash_log_app/core/theme/colors/semantic/chip_colors.dart';
import 'package:cash_log_app/core/theme/colors/semantic/dimmed_colors.dart';
import 'package:cash_log_app/core/theme/colors/semantic/foreground_colors.dart';
import 'package:cash_log_app/core/theme/colors/semantic/gradient_colors.dart';
import 'package:cash_log_app/core/theme/colors/semantic/input_colors.dart';
import 'package:cash_log_app/core/theme/colors/semantic/interactionLayer_colors.dart';
import 'package:cash_log_app/core/theme/colors/semantic/selection_colors.dart';
import 'package:cash_log_app/core/theme/colors/semantic/shadow_colors.dart';
import 'package:cash_log_app/core/theme/colors/semantic/surface_colors.dart';
import 'package:flutter/material.dart';

class AppColorScheme extends ThemeExtension<AppColorScheme>{
  final BackgroundColors backgroundColors;
  final SurfaceColors surfaceColors;
  final ForegroundColors forgroundColors;
  final AccentColors accentColors;
  final BorderColors borderColors;
  final ButtonColors buttonColors;
  final SelectionColors selectionColors;
  final InputColors inputColors;
  final InteractionlayerColors interactionlayerColors;
  final DimmedColors dimmedColors;
  final ShadowColors shadowColors;
  final ChipColors chipColors;
  final GradientColors gradientColors;

  const AppColorScheme({
    required this.backgroundColors,
    required this.surfaceColors,
    required this.forgroundColors,
    required this.accentColors,
    required this.borderColors,
    required this.buttonColors,
    required this.selectionColors,
    required this.inputColors,
    required this.interactionlayerColors,
    required this.dimmedColors,
    required this.shadowColors,
    required this.chipColors,
    required this.gradientColors,
  });


  @override
  AppColorScheme copyWith({
    BackgroundColors? backgroundColors,
    SurfaceColors? surfaceColors,
    ForegroundColors? forgroundColors,
    AccentColors? accentColors,
    BorderColors? borderColors,
    ButtonColors? buttonColors,
    SelectionColors? selectionColors,
    InputColors? inputColors,
    InteractionlayerColors? interactionlayerColors,
    DimmedColors? dimmedColors,
    ShadowColors? shadowColors,
    ChipColors? chipColors,
    GradientColors? gradientColors,
  }) {
    return AppColorScheme(
      backgroundColors: backgroundColors ?? this.backgroundColors,
      surfaceColors: surfaceColors ?? this.surfaceColors,
      forgroundColors: forgroundColors ?? this.forgroundColors,
      accentColors: accentColors ?? this.accentColors,
      borderColors: borderColors ?? this.borderColors,
      buttonColors: buttonColors ?? this.buttonColors,
      selectionColors: selectionColors ?? this.selectionColors,
      inputColors: inputColors ?? this.inputColors,
      interactionlayerColors: interactionlayerColors ?? this.interactionlayerColors,
      dimmedColors: dimmedColors ?? this.dimmedColors,
      shadowColors: shadowColors ?? this.shadowColors,
      chipColors: chipColors ?? this.chipColors,
      gradientColors: gradientColors ?? this.gradientColors,
    );
  }

  @override
  AppColorScheme lerp(AppColorScheme? other, double t) {
    if (other is! AppColorScheme) return this;
    return this;
  }
}