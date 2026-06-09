import 'package:cash_log_app/core/common_widget/badge/app_notification_badge.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

enum AppGhostIconType { primary, secondary }

enum AppGhostIconSize { lg, md, sm }

class AppGhostIcon extends StatefulWidget {
  final VoidCallback? onPressed;
  final AppGhostIconType type;
  final AppGhostIconSize size;
  final bool isLoading;
  final bool isFullWidth;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;
  final bool showBadge;

  const AppGhostIcon({
    super.key,
    required this.onPressed,
    this.type = AppGhostIconType.primary,
    this.size = AppGhostIconSize.lg,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.showBadge = false,
  });

  @override
  State<AppGhostIcon> createState() => _AppGhostIconState();
}

class _AppGhostIconState extends State<AppGhostIcon> {
  bool _isPressed = false;

  bool get _isDisabled => widget.onPressed == null;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final radius = widget.borderRadius ?? 8.0;

    return Listener(
      onPointerDown: _isDisabled ? null : (_) => setState(() => _isPressed = true),
      onPointerUp: _isDisabled ? null : (_) => setState(() => _isPressed = false),
      onPointerCancel: _isDisabled ? null : (_) => setState(() => _isPressed = false),
      child: GestureDetector(
        onTap: _isDisabled ? null : widget.onPressed,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 120),
              curve: Curves.easeInOut,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(_radius),
                child: Container(
                  width: _width,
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
                      _buildChild(colors),
                    ],
                  ),
                ),
              ),
            ),
            if (widget.showBadge)
              Positioned(
                top: 2,
                right: 2,
                child: AppNotificationBadge(
                  type: AppNotificationBadgeType.dot,
                  style: AppNotificationBadgeStyle.notification,
                ),
              ),
          ],
        )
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
    AppGhostIconSize.lg => 32,
    AppGhostIconSize.md => 28,
    AppGhostIconSize.sm => 24,
  };

  double get _width => switch (widget.size) {
    AppGhostIconSize.lg => 32,
    AppGhostIconSize.md => 28,
    AppGhostIconSize.sm => 24,
  };

  TextStyle get _textStyle => switch (widget.size) {
    AppGhostIconSize.lg => AppTypography.label1Medium,
    AppGhostIconSize.md => AppTypography.label2Medium,
    AppGhostIconSize.sm => AppTypography.label3Medium,
  };

  double get _iconSize => switch (widget.size) {
    AppGhostIconSize.lg => AppIconSize.icon24,
    AppGhostIconSize.md => AppIconSize.icon20,
    AppGhostIconSize.sm => AppIconSize.icon16,
  };

  double get _radius => switch (widget.size) {
    AppGhostIconSize.lg => AppRadius.r8,
    AppGhostIconSize.md => AppRadius.r6,
    AppGhostIconSize.sm => AppRadius.r4,
  };

  double get _iconLabelSpacing => switch (widget.size) {
    AppGhostIconSize.lg => AppSpacing.s4,
    AppGhostIconSize.md => AppSpacing.s2,
    AppGhostIconSize.sm => AppSpacing.s2,
  };

  double get _loadingIconSize => switch (widget.size) {
    AppGhostIconSize.lg => AppIconSize.icon24,
    AppGhostIconSize.md => AppIconSize.icon20,
    AppGhostIconSize.sm => AppIconSize.icon16,
  };

  // ───────── Color ─────────
  Color _resolvedBackgroundColor(AppColorScheme colors) {
    if (widget.backgroundColor != null) return widget.backgroundColor!;

    if (_isDisabled) {
      return switch (widget.type) {
        AppGhostIconType.primary   => colors.interactionlayerColors.indigo.withValues(alpha: 0.0),
        AppGhostIconType.secondary => colors.interactionlayerColors.dark.withValues(alpha: 0.0),
      };
    }

    if (widget.isLoading || _isPressed) {
      return switch (widget.type) {
        AppGhostIconType.primary   => colors.interactionlayerColors.indigo.withValues(alpha: 0.12),
        AppGhostIconType.secondary => colors.interactionlayerColors.dark.withValues(alpha: 0.12),
      };
    }

    return switch (widget.type) {
      AppGhostIconType.primary   => colors.interactionlayerColors.indigo.withValues(alpha: 0.0),
      AppGhostIconType.secondary => colors.interactionlayerColors.dark.withValues(alpha: 0.0),
    };
  }

  Color _resolvedTextColor(AppColorScheme colors) {
    if (widget.textColor != null) return widget.textColor!;

    final color = switch (widget.type) {
      AppGhostIconType.primary   => colors.forgroundColors.primary,
      AppGhostIconType.secondary => colors.forgroundColors.neutralSubtle,
    };

    return _isDisabled ? color.withValues(alpha: 0.4) : color;
  }
}