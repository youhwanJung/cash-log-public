import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

enum AppAllCheckState { unselected, selected }

class AppAllCheck extends StatefulWidget {
  final String? label;
  final bool readOnly;
  final bool enabled;
  final AppAllCheckState? value;
  final ValueChanged<AppAllCheckState>? onChanged;
  final double? width;

  const AppAllCheck({
    super.key,
    this.label,
    this.readOnly = false,
    this.enabled = true,
    this.value,
    this.onChanged,
    this.width,
  });

  @override
  State<AppAllCheck> createState() => _AppAllCheckState();
}

class _AppAllCheckState extends State<AppAllCheck> {
  late AppAllCheckState _value;
  bool _isPressed = false;

  bool get _isDisabled => !widget.enabled;
  bool get _isReadOnly => widget.readOnly;
  bool get _isSelected => _value == AppAllCheckState.selected;

  @override
  void initState() {
    super.initState();
    _value = widget.value ?? AppAllCheckState.unselected;
  }

  @override
  void didUpdateWidget(AppAllCheck oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != null && widget.value != oldWidget.value) {
      setState(() => _value = widget.value!);
    }
  }

  void _handleTap() {
    if (_isDisabled || _isReadOnly) return;
    setState(() {
      _value = _isSelected
          ? AppAllCheckState.unselected
          : AppAllCheckState.selected;
      widget.onChanged?.call(_value);
    });
  }

  Color _checkboxBgColor(AppColorScheme colors) {
    if (_isDisabled || _isReadOnly) {
      return _isSelected
          ? colors.selectionColors.fillSelected.withOpacity(0.4)
          : colors.interactionlayerColors.dark.withValues(alpha: 0.04);
    }
    return _isSelected
        ? colors.selectionColors.fillSelected
        : colors.selectionColors.fillNormal;
  }

  Widget _buildCheckIcon(AppColorScheme colors) {
    if (!_isSelected && (_isReadOnly || _isDisabled)) {
      return const SizedBox.shrink();
    }
    return Icon(
      FluentIcons.checkmark_24_filled,
      size: AppIconSize.icon14,
      color: _isSelected
          ? colors.selectionColors.fgSelectedInverse
          : colors.selectionColors.fgNormal,
    );
  }

  Widget _buildCheckbox(AppColorScheme colors) {
    final bgColor = _checkboxBgColor(colors);
    final overlayColor = _isSelected
        ? colors.interactionlayerColors.light.withValues(alpha: 0.12)
        : colors.interactionlayerColors.dark.withValues(alpha: 0.04);
    final border = _isSelected
        ? null
        : Border.all(color: colors.borderColors.neutralStrong, width: 1);

    return SizedBox(
      width: 20,
      height: 20,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(AppRadius.r6),
              border: border,
            ),
          ),
          if (_isPressed)
            Container(
              decoration: BoxDecoration(
                color: overlayColor,
                borderRadius: BorderRadius.circular(AppRadius.r6),
              ),
            ),
          Center(child: _buildCheckIcon(colors)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    final containerColor = _isDisabled
        ? colors.surfaceColors.neutralSubtlest          // disabled
        : _isPressed
        ? colors.interactionlayerColors.dark.withValues(alpha: 0.04)  // pressed
        : colors.surfaceColors.neutralSubtlest;  // normal

    return Listener(
      onPointerDown: (_) => !_isDisabled && !_isReadOnly ? setState(() => _isPressed = true) : null,
      onPointerUp: (_) => !_isDisabled && !_isReadOnly ? setState(() => _isPressed = false) : null,
      onPointerCancel: (_) => !_isDisabled && !_isReadOnly ? setState(() => _isPressed = false) : null,
      child: GestureDetector(
        onTap: _handleTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          width: widget.width ?? double.infinity, // 추가
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: AppSpacing.s16,
          ),
          decoration: BoxDecoration(
            color: containerColor,
            borderRadius: BorderRadius.circular(AppRadius.r12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildCheckbox(colors),
              const SizedBox(width: AppSpacing.s8),
              if (widget.label != null)
                Text(
                  widget.label!,
                  style: AppTypography.label1Regular.copyWith(
                    color: _isDisabled
                        ? colors.forgroundColors.neutral.withValues(alpha: 0.4)
                        : colors.forgroundColors.neutral,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}