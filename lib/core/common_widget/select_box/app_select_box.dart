// core/common_widget/select_box/app_select_box.dart
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

class AppSelectBox extends StatefulWidget {
  final Widget? label;
  final String? hint;
  final String? selectedValue;
  final String? infoMessage;
  final String? errorText;
  final bool readOnly;
  final bool enabled;
  final VoidCallback? onTap;

  const AppSelectBox({
    super.key,
    this.label,
    this.hint,
    this.selectedValue,
    this.infoMessage,
    this.errorText,
    this.readOnly = false,
    this.enabled = true,
    this.onTap,
  });

  @override
  State<AppSelectBox> createState() => _AppSelectBoxState();
}

class _AppSelectBoxState extends State<AppSelectBox> {
  bool _isPressed = false;

  bool get _isError => widget.errorText != null;
  bool get _isDisabled => !widget.enabled;
  bool get _isReadOnly => widget.readOnly;
  bool get _hasValue => widget.selectedValue != null;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.s2),
            child: widget.label!,
          ),
          const SizedBox(height: AppSpacing.s6),
        ],
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s2),
          child: _buildSelectBox(colors),
        ),
        if (widget.errorText != null || widget.infoMessage != null) ...[
          const SizedBox(height: AppSpacing.s6),
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.s2),
            child: _buildMessage(colors),
          ),
        ],
      ],
    );
  }

  Widget _buildSelectBox(AppColorScheme colors) {
    return Listener(
      onPointerDown: _isDisabled || _isReadOnly ? null : (_) => setState(() => _isPressed = true),
      onPointerUp: _isDisabled || _isReadOnly ? null : (_) => setState(() => _isPressed = false),
      onPointerCancel: _isDisabled || _isReadOnly ? null : (_) => setState(() => _isPressed = false),
      child: GestureDetector(
        onTap: _isDisabled || _isReadOnly ? null : widget.onTap,
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: _resolvedBackgroundColor(colors),
            borderRadius: BorderRadius.circular(AppRadius.r10),
            border: Border.all(color: _resolvedBorderColor(colors)),
            boxShadow: _isPressed && !_isError
                ? [const BoxShadow(color: Color(0xFFB8C4FE), spreadRadius: 2)]
                : null,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _hasValue ? widget.selectedValue! : (widget.hint ?? ''),
                    style: AppTypography.label2Medium.copyWith(
                      color: _resolvedTextColor(colors),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  FluentIcons.chevron_down_24_regular,
                  size: AppIconSize.icon20,
                  color: _isDisabled
                      ? colors.forgroundColors.neutralSubtlest.withValues(alpha: 0.4)
                      : colors.forgroundColors.neutralSubtlest,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMessage(AppColorScheme colors) {
    final isError = _isError;
    return Row(
      children: [
        Icon(
          FluentIcons.info_24_filled,
          size: AppIconSize.icon16,
          color: colors.forgroundColors.neutralSubtlest,
        ),
        const SizedBox(width: AppSpacing.s6),
        Text(
          isError ? widget.errorText! : widget.infoMessage!,
          style: AppTypography.c1Regular.copyWith(
            color: colors.forgroundColors.neutralSubtler,
          ),
        ),
      ],
    );
  }

  Color _resolvedBackgroundColor(AppColorScheme colors) {
    if (_isDisabled || _isReadOnly) return colors.inputColors.fillDisabled;
    return colors.inputColors.fillNormal;
  }

  Color _resolvedBorderColor(AppColorScheme colors) {
    if (_isError) return colors.inputColors.borderError;
    if (_isPressed) return colors.inputColors.borderFocused;
    return colors.inputColors.borderNormal;
  }

  Color _resolvedTextColor(AppColorScheme colors) {
    if (_isDisabled) {
      return _hasValue
          ? colors.forgroundColors.neutral.withValues(alpha: 0.4)
          : colors.forgroundColors.placeholder.withValues(alpha: 0.4);
    }
    if (!_hasValue) return colors.forgroundColors.placeholder;
    return colors.forgroundColors.neutral;
  }
}