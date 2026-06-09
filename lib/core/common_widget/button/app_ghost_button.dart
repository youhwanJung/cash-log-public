import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

enum AppGhostButtonType { primary, secondary }
enum AppGhostButtonSize { lg, md, sm }

class AppGhostButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppGhostButtonType type;
  final AppGhostButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;

  const AppGhostButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = AppGhostButtonType.primary,
    this.size = AppGhostButtonSize.lg,
    this.isLoading = false,
    this.isFullWidth = false,
    this.prefixIcon,
    this.suffixIcon,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
  });

  @override
  State<AppGhostButton> createState() => _AppGhostButtonState();
}

class _AppGhostButtonState extends State<AppGhostButton> {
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
        child: AnimatedSize(
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeInOut,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(_radius),
            child: Container(
              width: widget.isLoading
                  ? _height
                  : widget.isFullWidth ? double.infinity : null,
              height: _height,
              decoration: BoxDecoration(
                color: _resolvedBackgroundColor(colors),
                borderRadius: BorderRadius.circular(_radius),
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
                            ? colors.interactionlayerColors.light.withValues(alpha: 0.12)
                            : colors.interactionlayerColors.light.withValues(alpha: 0.0),
                        borderRadius: BorderRadius.circular(radius),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: _buildChild(colors),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ───────── Child ─────────
  Widget _buildChild(AppColorScheme colors) {
    if (widget.isLoading) return _buildLoader(colors);
    return _buildContent(colors);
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
    AppGhostButtonSize.lg => 32,
    AppGhostButtonSize.md => 28,
    AppGhostButtonSize.sm => 24,
  };

  TextStyle get _textStyle => switch (widget.size) {
    AppGhostButtonSize.lg => AppTypography.label1Medium,
    AppGhostButtonSize.md => AppTypography.label2Medium,
    AppGhostButtonSize.sm => AppTypography.label3Medium,
  };

  double get _iconSize => switch (widget.size) {
    AppGhostButtonSize.lg => AppIconSize.icon18,
    AppGhostButtonSize.md => AppIconSize.icon16,
    AppGhostButtonSize.sm => AppIconSize.icon14,
  };

  double get _radius => switch (widget.size) {
    AppGhostButtonSize.lg => AppRadius.r8,
    AppGhostButtonSize.md => AppRadius.r6,
    AppGhostButtonSize.sm => AppRadius.r4,
  };

  double get _iconLabelSpacing => switch (widget.size) {
    AppGhostButtonSize.lg => AppSpacing.s4,
    AppGhostButtonSize.md => AppSpacing.s2,
    AppGhostButtonSize.sm => AppSpacing.s2,
  };

  double get _loadingIconSize => switch (widget.size) {
    AppGhostButtonSize.lg => AppIconSize.icon24,
    AppGhostButtonSize.md => AppIconSize.icon20,
    AppGhostButtonSize.sm => AppIconSize.icon16,
  };

  // ───────── Color ─────────
  Color _resolvedBackgroundColor(AppColorScheme colors) {
    if (widget.backgroundColor != null) return widget.backgroundColor!;

    if (_isDisabled) {
      return switch (widget.type) {
        AppGhostButtonType.primary   => colors.interactionlayerColors.indigo.withValues(alpha: 0.0),
        AppGhostButtonType.secondary => colors.interactionlayerColors.dark.withValues(alpha: 0.0),
      };
    }

    if (widget.isLoading || _isPressed) {
      return switch (widget.type) {
        AppGhostButtonType.primary   => colors.interactionlayerColors.indigo.withValues(alpha: 0.12),
        AppGhostButtonType.secondary => colors.interactionlayerColors.dark.withValues(alpha: 0.12),
      };
    }

    return switch (widget.type) {
      AppGhostButtonType.primary   => colors.interactionlayerColors.indigo.withValues(alpha: 0.0),
      AppGhostButtonType.secondary => colors.interactionlayerColors.dark.withValues(alpha: 0.0),
    };
  }

  Color _resolvedTextColor(AppColorScheme colors) {
    if (widget.textColor != null) return widget.textColor!;
    final color = switch (widget.type) {
      AppGhostButtonType.primary   => colors.forgroundColors.primary,
      AppGhostButtonType.secondary => colors.forgroundColors.neutralSubtle,
    };
    return _isDisabled ? color.withValues(alpha: 0.4) : color;
  }
}