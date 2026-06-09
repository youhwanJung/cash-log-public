import 'package:cash_log_app/core/theme/colors/app_colors.dart';
import 'package:cash_log_app/core/theme/app_opacity.dart';
import 'package:flutter/material.dart';

class AppInteractionLayer {
  final Color color;
  final double opacity;

  const AppInteractionLayer({required this.color, required this.opacity});

  Color get resolved => color.withValues(alpha: opacity / 100);
}

class AppInteractionIndigo {
  static final pressed = AppInteractionLayer(
    color: AppColors.interactionLayerIndigo,
    opacity: AppOpacity.o4,
  );

  static const loading = AppInteractionLayer(
    color: AppColors.interactionLayerIndigo,
    opacity: AppOpacity.o8,
  );
}

class AppInteractionDark {
  static const pressed = AppInteractionLayer(
    color: AppColors.interactionLayerDark,
    opacity: AppOpacity.o4,
  );

  static const loading = AppInteractionLayer(
    color: AppColors.interactionLayerDark,
    opacity: AppOpacity.o6,
  );
}