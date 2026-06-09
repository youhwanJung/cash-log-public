import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

enum AppLinkButtonType { primary, secondary }

enum AppLinkButtonSize { lg, md, sm }

class AppLinkButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppLinkButtonType type;
  final AppLinkButtonSize size;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;
  final bool underline; // 추가

  const AppLinkButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = AppLinkButtonType.primary,
    this.size = AppLinkButtonSize.lg,
    this.isLoading = false,
    this.isFullWidth = false,
    this.prefixIcon,
    this.suffixIcon,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.underline = true, // 기본값 true
  });

  @override
  State<AppLinkButton> createState() => _AppLinkButtonState();
}

class _AppLinkButtonState extends State<AppLinkButton> {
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
        widget.onPressed?.call();
      },
      onPointerCancel: (_) {
        setState(() => _isPressed = false);
      },
      child: AnimatedSize(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeInOut,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(_radius),
          child: Container(
            width: widget.isLoading
                ? _height
                : widget.isFullWidth
                ? double.infinity
                : null,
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
          style: _textStyle.copyWith(
            color: _resolvedTextColor(colors),
            decoration: widget.underline ? TextDecoration.underline : TextDecoration.none,
            decorationColor: widget.underline ? _resolvedTextColor(colors) : null,
          ),
        ),
        if (widget.suffixIcon != null) ...[
          SizedBox(width: _iconLabelSpacing),
          Icon(widget.suffixIcon, size: _iconSize, color: _resolvedTextColor(colors)),
        ],
      ],
    );
  }

  // ───────── Size ─────────
  double get _height => 24.0;

  TextStyle get _textStyle => AppTypography.label3Regular;

  double get _iconSize => AppIconSize.icon14;

  double get _radius => AppRadius.r6;

  double get _iconLabelSpacing => switch (widget.size) {
    AppLinkButtonSize.lg => AppSpacing.s4,
    AppLinkButtonSize.md => AppSpacing.s2,
    AppLinkButtonSize.sm => AppSpacing.s2,
  };

  double get _loadingIconSize => AppIconSize.icon14;

  // ───────── Color ─────────
  Color _resolvedBackgroundColor(AppColorScheme colors) {
    if (widget.backgroundColor != null) return widget.backgroundColor!;
    if (_isDisabled) return Colors.transparent;
    if (widget.isLoading || _isPressed) return colors.interactionlayerColors.dark.withValues(alpha: 0.12);
    return Colors.transparent;
  }

  Color _resolvedTextColor(AppColorScheme colors) {
    if (widget.textColor != null) return widget.textColor!;
    final color = colors.forgroundColors.neutralSubtler;
    return _isDisabled ? color.withValues(alpha: 0.4) : color;
  }
}