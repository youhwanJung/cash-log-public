import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

enum AppSnsButtonType { kakao, naver, google }

class AppSnsButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final AppSnsButtonType type;
  final bool isLoading;
  final bool isFullWidth;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;

  const AppSnsButton({
    super.key,
    required this.onPressed,
    this.type = AppSnsButtonType.kakao,
    this.isLoading = false,
    this.isFullWidth = false,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
  });

  @override
  State<AppSnsButton> createState() => _AppSnsButtonState();
}

class _AppSnsButtonState extends State<AppSnsButton> {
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
          width: widget.isFullWidth ? double.infinity : null,
          height: 52,
          decoration: BoxDecoration(
            color: _resolvedBackgroundColor(colors),
            borderRadius: BorderRadius.circular(AppRadius.r10),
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
                    color: widget.type == AppSnsButtonType.google
                        ? widget.isLoading
                        ? colors.interactionlayerColors.dark.withValues(alpha: 0.16)
                        : _isPressed
                        ? colors.interactionlayerColors.dark.withValues(alpha: 0.04)
                        : colors.interactionlayerColors.dark.withValues(alpha: 0.0)
                        : widget.isLoading
                        ? colors.interactionlayerColors.light.withValues(alpha: 0.16)
                        : _isPressed
                        ? colors.interactionlayerColors.light.withValues(alpha: 0.12)
                        : colors.interactionlayerColors.light.withValues(alpha: 0.0),
                    borderRadius: BorderRadius.circular(radius),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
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
      width: AppIconSize.icon28,
      height: AppIconSize.icon28,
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
        _buildSnsIcon(),
        SizedBox(width: AppSpacing.s6),
        _buildLabel(colors),
      ],
    );
  }

  Widget _buildLabel(AppColorScheme colors) {
    final lavel = switch (widget.type) {
      AppSnsButtonType.kakao  => '카카오로 로그인',
      AppSnsButtonType.naver  => '네이버로 로그인',
      AppSnsButtonType.google => '구글로 로그인',
    };

    return Text(
      lavel,
      style: AppTypography.label1Medium.copyWith(color: _resolvedTextColor(colors)),
    );
  }

  Widget _buildSnsIcon() {
    final assetPath = switch (widget.type) {
      AppSnsButtonType.kakao  => 'assets/svg/logo_kakaotalk.svg',
      AppSnsButtonType.naver  => 'assets/svg/logo_naver.svg',
      AppSnsButtonType.google => 'assets/svg/logo_google.svg',
    };

    return Opacity(
      opacity: _isDisabled ? 0.4 : 1.0,
      child: SvgPicture.asset(assetPath, width: AppIconSize.icon20, height: AppIconSize.icon20),
    );
  }



  // ───────── Color ─────────
  Color _resolvedBackgroundColor(AppColorScheme colors) {
    if (widget.backgroundColor != null) return widget.backgroundColor!;
    final color = switch (widget.type) {
      AppSnsButtonType.kakao   => colors.accentColors.yellow,
      AppSnsButtonType.naver => colors.accentColors.green,
      AppSnsButtonType.google  => colors.buttonColors.tertiaryFill,
    };
    return _isDisabled ? color.withValues(alpha: 0.4) : color;
  }

  Color _resolvedTextColor(AppColorScheme colors) {
    if (widget.textColor != null) return widget.textColor!;
    final color = switch (widget.type) {
      AppSnsButtonType.kakao   => colors.forgroundColors.neutralStatic,
      AppSnsButtonType.naver => colors.forgroundColors.inverseStatic,
      AppSnsButtonType.google  => colors.forgroundColors.neutralSubtle,
    };
    return _isDisabled ? color.withValues(alpha: 0.4) : color;
  }

  Border? _resolvedBorder(AppColorScheme colors) {
    return switch (widget.type) {
      AppSnsButtonType.google => Border.all(
        color: colors.borderColors.neutralStrong.withValues(
          alpha: _isDisabled ? 0.4 : 1.0,
        ),
        width: 1,
      ),
      _ => null,
    };
  }
}