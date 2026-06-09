import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

enum AppIconType { primary, secondary, negative }

enum IconSize { xl, lg, md, sm }

class AppIcon extends StatefulWidget {
  final VoidCallback? onPressed;
  final AppIconType type;
  final IconSize size;
  final bool isLoading;
  final bool isFullWidth;
  final IconData icon;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;

  const AppIcon({
    super.key,
    required this.onPressed,
    required this.icon,
    this.type = AppIconType.primary,
    this.size = IconSize.xl,
    this.isLoading = false,
    this.isFullWidth = false,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
  });

  @override
  State<AppIcon> createState() => _AppIconState();
}

class _AppIconState extends State<AppIcon> {
  bool _isPressed = false;

  bool get _isDisabled => widget.onPressed == null;

  void _onTapDown(_) {
    if (_isDisabled) return;
    setState(() => _isPressed = true);
  }

  void _onTapUp(_) {
    if (_isDisabled) return;
    setState(() => _isPressed = false);
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final radius = widget.borderRadius ?? 8.0;

    return GestureDetector(
      onTap: _isDisabled ? null : widget.onPressed,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeInOut,
        width: _width,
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
                      ? colors.interactionlayerColors.light.withValues(alpha: 0.12)
                      : colors.interactionlayerColors.light.withValues(alpha: 0.0),
                  borderRadius: BorderRadius.circular(radius),
                ),
              ),
            ),
            _buildChild(colors),
          ],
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
        Icon(widget.icon, size: _iconSize, color: _resolvedTextColor(colors)),
      ],
    );
  }

  // ───────── Size ─────────
  double get _height => switch (widget.size) {
    IconSize.xl => 52,
    IconSize.lg => 48,
    IconSize.md => 36,
    IconSize.sm => 28,
  };

  double get _width => switch (widget.size) {
    IconSize.xl => 52,
    IconSize.lg => 48,
    IconSize.md => 36,
    IconSize.sm => 28,
  };

  double get _iconSize => switch (widget.size) {
    IconSize.xl => AppIconSize.icon24,
    IconSize.lg => AppIconSize.icon24,
    IconSize.md => AppIconSize.icon20,
    IconSize.sm => AppIconSize.icon18,
  };

  double get _radius => switch (widget.size) {
    IconSize.xl => AppRadius.r10,
    IconSize.lg => AppRadius.r10,
    IconSize.md => AppRadius.r8,
    IconSize.sm => AppRadius.r6
  };

  double get _loadingIconSize => switch (widget.size) {
    IconSize.xl => AppIconSize.icon28,
    IconSize.lg => AppIconSize.icon24,
    IconSize.md => AppIconSize.icon20,
    IconSize.sm => AppIconSize.icon18,
  };


  // ───────── Color ─────────
  Color _resolvedBackgroundColor(AppColorScheme colors) {
    if (widget.backgroundColor != null) return widget.backgroundColor!;

    final color = switch (widget.type) {
      AppIconType.primary   => colors.buttonColors.primaryFill,
      AppIconType.secondary => colors.buttonColors.tertiaryFill,
      AppIconType.negative  => colors.buttonColors.tertiaryFill,
    };

    return _isDisabled ? color.withValues(alpha: 0.4) : color;
  }

  Color _resolvedTextColor(AppColorScheme colors) {
    if (widget.textColor != null) return widget.textColor!;

    final color = switch (widget.type) {
      AppIconType.primary   => colors.forgroundColors.inverseStatic,
      AppIconType.secondary => colors.forgroundColors.neutralSubtle,
      AppIconType.negative  => colors.forgroundColors.negative,
    };

    return _isDisabled ? color.withValues(alpha: 0.4) : color;
  }

  Border? _resolvedBorder(AppColorScheme colors) {
    return switch (widget.type) {
      AppIconType.secondary || AppIconType.negative => Border.all(
        color: colors.borderColors.neutralStrong.withValues(
          alpha: _isDisabled ? 0.4 : 1.0,
        ),
        width: 1,
      ),
      _ => null,
    };
  }
}