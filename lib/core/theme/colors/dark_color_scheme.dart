import 'dart:ui';

import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/colors/app_colors.dart';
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

const darkColorScheme = AppColorScheme(
    backgroundColors: BackgroundColors(
      normal: AppColors.neutralDark5,
      transparent: Color(0x00202127),
      neutral: AppColors.neutralDark5
    ),
    surfaceColors: SurfaceColors(
        normal: AppColors.neutralDark5,
        subtle: AppColors.neutralDark10,
        subtler: AppColors.neutralDark5,
        neutralStrong: AppColors.neutralDark95,
        neutralSubtle: AppColors.neutralDark40,
        neutralSubtler: AppColors.neutralDark20,
        neutralSubtlest: AppColors.neutralDark10,
        primary: AppColors.indigoDark70,
        primarySubtle: AppColors.indigoDark10,
        notification: AppColors.redLight70,
        notificationSubtle: AppColors.redDark20,
        primarySubtler: AppColors.indigoDark5
    ),
    forgroundColors: ForegroundColors(
        neutral: AppColors.neutralDark95,
        neutralSubtle: AppColors.neutralDark80,
        neutralSubtler: AppColors.neutralDark60,
        neutralSubtlest: AppColors.neutralDark50,
        placeholder: AppColors.neutralDark50,
        iconPlaceholder: AppColors.neutralDark40,
        neutralStatic: AppColors.neutralDark5,
        inverse: AppColors.neutralDark5,
        inverseStatic: AppColors.common0,
        inverseStaticSubtle: Color(0xA3FFFFFF),
        primary: AppColors.indigoDark90,
        notification: AppColors.redDark80,
        negative: AppColors.redDark80,
        positive: AppColors.tealDark80
    ),
    accentColors: AccentColors(
        red: AppColors.redDark80,
        redSubtle: AppColors.redDark10,
        orange: AppColors.orangeDark80,
        orangeSubtle: AppColors.orangeDark10,
        blue: AppColors.blueDark80,
        blueSubtle: AppColors.blueDark10,
        teal: AppColors.tealDark80,
        tealSubtle: AppColors.tealDark10,
        indigo: AppColors.indigoDark90,
        indigoSubtle: AppColors.indigoDark10,
        yellow: AppColors.yellowDark90,
        yellowSubtle: AppColors.common0,
        green: AppColors.greenDark70,
        greenSubtle: AppColors.common0,
        violet: AppColors.common0,
        violetSubtle: AppColors.common0
    ),
    borderColors: BorderColors(
        neutral: AppColors.neutralDark20,
        neutralStronger: AppColors.neutralDark95,
        neutralStrong: AppColors.neutralDark30,
        neutralSubtle: AppColors.neutralDark10,
        primary: AppColors.indigoDark80,
        inverseStatic: AppColors.common0
    ),
    buttonColors: ButtonColors(
        addFill: AppColors.neutralDark20,
        primaryFill: AppColors.indigoDark70,
        secondaryFill: AppColors.indigoDark10,
        tertiaryFill: AppColors.neutralDark5
    ),
    selectionColors: SelectionColors(
      fillNormal: AppColors.neutralDark5,
      fillDisabled: AppColors.neutralDark10,
      fillSelected: AppColors.indigoDark70,
      fgNormal: AppColors.neutralDark30,
      fgSelectedInverse: AppColors.common0,
      fgSelectedPrimary: AppColors.indigoDark80,
    ),
    inputColors: InputColors(
        fillNormal: AppColors.neutralDark10,
        fillDisabled: AppColors.neutralDark20,
        borderNormal: AppColors.neutralDark5,
        borderFocused: AppColors.indigoDark70,
        outlineFocused: AppColors.indigoDark30,
        borderError: AppColors.redDark80,
        fillSurface: AppColors.neutralDark20
    ),
    interactionlayerColors: InteractionlayerColors(
        dark: AppColors.common100,
        light: AppColors.common0,
        indigo: AppColors.indigoDark70
    ),
    dimmedColors: DimmedColors(
      normal: Color(0x7A000000),
      strong: Color(0xB8000000),
    ),
    shadowColors: ShadowColors(
        primary: AppColors.indigoLight80,
        neutral: AppColors.neutralDark95Opacity2,
        primaryNormal: AppColors.transparent
    ),
    chipColors: ChipColors(
        choiceFillNormal: AppColors.neutralDark10,
        choiceFillSelected: AppColors.indigoDark70
    ),
    gradientColors: GradientColors(
        normal100: AppColors.neutralDark5,
        normal0: AppColors.neutralDark5
    )
);