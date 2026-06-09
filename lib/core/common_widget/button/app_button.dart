import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

enum AppButtonType { primary, secondary, negative, tertiary }
enum ButtonSize { xl, lg, md, sm }

class AppButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final ButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;
  final double? width;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = AppButtonType.primary,
    this.size = ButtonSize.xl,
    this.isLoading = false,
    this.isFullWidth = false,
    this.prefixIcon,
    this.suffixIcon,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.width
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _isPressed = false;

  bool get _isDisabled => widget.onPressed == null;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final radius = widget.borderRadius ?? 8.0;

    return Listener(
      onPointerDown: (_) {
        if (_isDisabled) return;
        setState(() => _isPressed = true);
      },
      onPointerUp: (_) {
        if (_isDisabled) return;
        setState(() => _isPressed = false);
      },
      onPointerCancel: (_) {
        setState(() => _isPressed = false);
      },
      child: GestureDetector(
        onTap: _isDisabled ? null : widget.onPressed,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeInOut,
          width: widget.width ?? (widget.isFullWidth ? double.infinity : null),
          height: _height,
          decoration: BoxDecoration(
            color: _resolvedBackgroundColor(colors),
            borderRadius: BorderRadius.circular(_radius),
            border: _resolvedBorder(colors),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color: widget.isLoading
                        ? colors.interactionlayerColors.light.withValues(alpha: 0.16)
                        : _isPressed
                        ? widget.type == AppButtonType.secondary
                        ? colors.interactionlayerColors.indigo.withValues(alpha: 0.04)
                        : colors.interactionlayerColors.light.withValues(alpha: 0.12)
                        : colors.interactionlayerColors.light.withValues(alpha: 0.0),
                    borderRadius: BorderRadius.circular(radius),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: _horizontalPadding),
                child: _buildChild(colors),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ───────── Child ─────────
  Widget _buildChild(AppColorScheme colors) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 150),
      child: widget.isLoading ? _buildLoader(colors) : _buildContent(colors),
    );
  }

  Widget _buildLoader(AppColorScheme colors) {
    return SizedBox(
      key: const ValueKey('loader'),
      width: _loadingIconSize,
      height: _loadingIconSize,
      child: SvgPicture.asset(
        'assets/svg/loading.svg',
        colorFilter: ColorFilter.mode(_resolvedTextColor(colors), BlendMode.srcIn),
      ),
    );
  }

  Widget _buildContent(AppColorScheme colors) {
    return Row(
      key: const ValueKey('content'),
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.prefixIcon != null) ...[
          Icon(widget.prefixIcon, size: _iconSize, color: _resolvedTextColor(colors)),
          SizedBox(width: _iconLabelSpacing),
        ],
        Text(
          widget.label,
          style: _textStyle.copyWith(color: _resolvedTextColor(colors)),
        ),
        if (widget.suffixIcon != null) ...[
          SizedBox(width: _iconLabelSpacing),
          Icon(widget.suffixIcon, size: _iconSize, color: _resolvedTextColor(colors)),
        ],
      ],
    );
  }

  // ───────── Size ─────────
  double get _height => switch (widget.size) {
    ButtonSize.xl => 52,
    ButtonSize.lg => 48,
    ButtonSize.md => 36,
    ButtonSize.sm => 28,
  };

  TextStyle get _textStyle => switch (widget.size) {
    ButtonSize.xl => AppTypography.label1Medium,
    ButtonSize.lg => AppTypography.label2Medium,
    ButtonSize.md => AppTypography.label3Medium,
    ButtonSize.sm => AppTypography.label3Medium,
  };

  double get _iconSize => switch (widget.size) {
    ButtonSize.xl => AppIconSize.icon18,
    ButtonSize.lg => AppIconSize.icon16,
    ButtonSize.md => AppIconSize.icon14,
    ButtonSize.sm => AppIconSize.icon14,
  };

  double get _radius => switch (widget.size) {
    ButtonSize.xl => AppRadius.r10,
    ButtonSize.lg => AppRadius.r10,
    ButtonSize.md => AppRadius.r8,
    ButtonSize.sm => AppRadius.r6,
  };

  double get _horizontalPadding => switch (widget.size) {
    ButtonSize.xl => AppSpacing.s20,
    ButtonSize.lg => AppSpacing.s16,
    ButtonSize.md => AppSpacing.s12,
    ButtonSize.sm => AppSpacing.s8,
  };

  double get _iconLabelSpacing => switch (widget.size) {
    ButtonSize.xl => AppSpacing.s6,
    ButtonSize.lg => AppSpacing.s6,
    ButtonSize.md => AppSpacing.s4,
    ButtonSize.sm => AppSpacing.s2,
  };

  double get _loadingIconSize => switch (widget.size) {
    ButtonSize.xl => AppIconSize.icon28,
    ButtonSize.lg => AppIconSize.icon24,
    ButtonSize.md => AppIconSize.icon20,
    ButtonSize.sm => AppIconSize.icon18,
  };

  // ───────── Color ─────────
  Color _resolvedBackgroundColor(AppColorScheme colors) {
    if (widget.backgroundColor != null) return widget.backgroundColor!;
    final color = switch (widget.type) {
      AppButtonType.primary   => colors.buttonColors.primaryFill,
      AppButtonType.secondary => colors.buttonColors.secondaryFill,
      AppButtonType.tertiary => colors.buttonColors.tertiaryFill,
      AppButtonType.negative  => colors.buttonColors.tertiaryFill,
    };
    return _isDisabled ? color.withValues(alpha: 0.4) : color;
  }

  Color _resolvedTextColor(AppColorScheme colors) {
    // if (widget.textColor != null) return widget.textColor!;
    final color = switch (widget.type) {
      AppButtonType.primary   => colors.forgroundColors.inverseStatic,
      AppButtonType.tertiary => colors.forgroundColors.neutralSubtle,
      AppButtonType.negative  => colors.forgroundColors.negative,
      AppButtonType.secondary => colors.forgroundColors.primary
    };
    return color;
    return _isDisabled ? color.withValues(alpha: 0.4) : color;
  }

  Border? _resolvedBorder(AppColorScheme colors) {
    return switch (widget.type) {
      AppButtonType.tertiary || AppButtonType.negative => Border.all(
        color: colors.borderColors.neutralStrong.withValues(
          alpha: _isDisabled ? 0.4 : 1.0,
        ),
        width: 1,
      ),
      _ => null,
    };
  }
}