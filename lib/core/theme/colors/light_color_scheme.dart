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

const lightColorScheme = AppColorScheme(
    backgroundColors: BackgroundColors(
        normal: AppColors.common0,
        transparent: AppColors.transparent,
        neutral: AppColors.neutralLight5,
    ),
    surfaceColors: SurfaceColors(
        normal: AppColors.common0,
        subtle: AppColors.common0,
        subtler: AppColors.neutralLight5,
        neutralStrong: AppColors.neutralLight95,
        neutralSubtle: AppColors.neutralLight40,
        neutralSubtler: AppColors.neutralLight10,
        neutralSubtlest: AppColors.neutralLight5,
        primary: AppColors.indigoLight80,
        primarySubtle: AppColors.indigoLight10,
        notification: AppColors.redLight80,
        notificationSubtle: AppColors.redLight10,
        primarySubtler: AppColors.indigoLight5
    ),
    forgroundColors: ForegroundColors(
        neutral: AppColors.neutralLight95,
        neutralSubtle: AppColors.neutralLight80,
        neutralSubtler: AppColors.neutralLight60,
        neutralSubtlest: AppColors.neutralLight50,
        placeholder: AppColors.neutralLight50,
        iconPlaceholder: AppColors.neutralLight40,
        neutralStatic: AppColors.neutralLight95,
        inverse: AppColors.common0,
        inverseStatic: AppColors.common0,
        inverseStaticSubtle: Color(0xA3FFFFFF),
        primary: AppColors.indigoLight80,
        positive : AppColors.tealLight80,
        notification: AppColors.redLight80,
        negative: AppColors.redLight80
    ),
    accentColors: AccentColors(
        red: AppColors.redLight80,
        redSubtle: AppColors.redLight10,
        orange: AppColors.orangeLight70,
        orangeSubtle: AppColors.orangeLight10,
        blue: AppColors.blueLight80,
        blueSubtle: AppColors.blueLight10,
        teal: AppColors.tealLight80,
        tealSubtle: AppColors.tealLight10,
        indigo: AppColors.indigoLight80,
        indigoSubtle: AppColors.indigoLight10,
        yellow: AppColors.yellowLight95,
        yellowSubtle: AppColors.yellowLight10,
        green: AppColors.greenLight80,
        greenSubtle: AppColors.greenLight10,
        violet: AppColors.violetLight80,
        violetSubtle: AppColors.violetLight80
    ),
    borderColors: BorderColors(
        neutral: AppColors.neutralLight20,
        neutralStronger: AppColors.neutralLight95,
        neutralStrong: AppColors.neutralLight30,
        neutralSubtle: AppColors.neutralLight10,
        primary: AppColors.indigoLight80,
        inverseStatic: AppColors.common0
    ),
    buttonColors: ButtonColors(
        addFill: AppColors.neutralLight5,
        primaryFill: AppColors.indigoLight80,
        secondaryFill: AppColors.indigoLight5,
        tertiaryFill: AppColors.common0
    ),
    selectionColors: SelectionColors(
        fillNormal: AppColors.common0,
        fillDisabled: AppColors.neutralLight10,
        fillSelected: AppColors.indigoLight80,
        fgNormal: AppColors.neutralLight40,
        fgSelectedInverse: AppColors.common0,
        fgSelectedPrimary: AppColors.indigoLight80,
    ),
    inputColors: InputColors(
        fillNormal: AppColors.common0,
        fillDisabled: AppColors.neutralLight5,
        borderNormal: AppColors.neutralLight30,
        borderFocused: AppColors.indigoLight80,
        outlineFocused: AppColors.indigoLight40,
        borderError: AppColors.redLight80,
        fillSurface: AppColors.neutralDark10
    ),
    interactionlayerColors: InteractionlayerColors(
        dark: AppColors.common100,
        light: AppColors.common0,
        indigo: AppColors.indigoLight80
    ),
    dimmedColors: DimmedColors(
        normal: Color(0x7A000000),
        strong: Color(0xB8000000),
    ),
    shadowColors: ShadowColors(
        primary: AppColors.indigoLight80,
        neutral: AppColors.neutralLight95Opacity2,
        primaryNormal: Color(0x145772FA)
    ),
    chipColors: ChipColors(
        choiceFillNormal: AppColors.common0,
        choiceFillSelected: AppColors.neutralLight95
    ),
    gradientColors: GradientColors(
        normal100: AppColors.common0,
        normal0: AppColors.common0
    )
);