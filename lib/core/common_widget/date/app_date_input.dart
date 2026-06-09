// app_date_input.dart

import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

enum AppDateInputType { defaultType, disabled, readOnly, error }

class AppDateInput extends StatefulWidget {
  final Widget? label;
  final String? hint;
  final String? infoMessage;
  final String? errorText;
  final AppDateInputType type;
  final DateTime? value;
  final ValueChanged<DateTime>? onChanged;
  final VoidCallback? onTap;
  final bool isInCard;

  const AppDateInput({
    super.key,
    this.label,
    this.hint,
    this.infoMessage,
    this.errorText,
    this.type = AppDateInputType.defaultType,
    this.value,
    this.onChanged,
    this.onTap,
    this.isInCard = false,
  });

  @override
  State<AppDateInput> createState() => _AppDateInputState();
}

class _AppDateInputState extends State<AppDateInput> {
  bool _isFocused = false;

  bool get _isDisabled => widget.type == AppDateInputType.disabled;
  bool get _isReadOnly => widget.type == AppDateInputType.readOnly;
  bool get _isError => widget.type == AppDateInputType.error || widget.errorText != null;

  String get _displayText {
    if (widget.value == null) return '';
    final d = widget.value!;
    return '${d.year}.${d.month.toString().padLeft(2, '0')}.${d.day.toString().padLeft(2, '0')}';
  }

  Future<void> _pickDate() async {
    if (_isDisabled || _isReadOnly) return;

    if (widget.onTap != null) {
      widget.onTap!.call();
      return;
    }

    setState(() => _isFocused = true);

    final picked = await showDatePicker(
      context: context,
      initialDate: widget.value ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    setState(() => _isFocused = false);

    if (picked != null) {
      widget.onChanged?.call(picked);
    }
  }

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
          child: Opacity(
            opacity: _isDisabled ? 0.4 : 1.0,
            child: GestureDetector(
              onTap: _pickDate,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.r10 + 2),
                  border: Border.all(
                    color: _isFocused ? const Color(0xFFB8C4FE) : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: _resolvedBackgroundColor(colors),
                    borderRadius: BorderRadius.circular(AppRadius.r10),
                    border: Border.all(color: _resolvedBorderColor(colors)),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: AppSpacing.s12),
                        child: Icon(
                          FluentIcons.calendar_ltr_24_regular,
                          size: AppIconSize.icon20,
                          color: _isDisabled
                              ? colors.forgroundColors.neutralSubtle.withValues(alpha: 0.4)
                              : colors.forgroundColors.neutralSubtle,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s8),
                      Expanded(
                        child: Text(
                          _displayText.isEmpty ? (widget.hint ?? '') : _displayText,
                          style: AppTypography.label1Regular.copyWith(
                            color: _displayText.isEmpty
                                ? colors.forgroundColors.placeholder
                                : _resolvedTextColor(colors),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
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

  Widget _buildMessage(AppColorScheme colors) {
    final isError = _isError && widget.errorText != null;
    final Color messageColor = isError
        ? colors.forgroundColors.negative
        : colors.forgroundColors.neutralSubtler;

    return Row(
      children: [
        Icon(
          FluentIcons.info_24_filled,
          size: AppIconSize.icon16,
          color: messageColor,
        ),
        const SizedBox(width: AppSpacing.s6),
        Text(
          isError ? widget.errorText! : widget.infoMessage!,
          style: AppTypography.c1Regular.copyWith(color: messageColor),
        ),
      ],
    );
  }

  Color _resolvedBackgroundColor(AppColorScheme colors) {
    if (_isDisabled || _isReadOnly) return colors.inputColors.fillDisabled;
    if (widget.isInCard) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      return isDark
          ? colors.inputColors.fillSurface
          : colors.inputColors.fillNormal;
    }
    return colors.inputColors.fillNormal;
  }

  Color _resolvedBorderColor(AppColorScheme colors) {
    if (_isError) return colors.inputColors.borderError;
    if (_isFocused) return colors.inputColors.borderFocused;
    return colors.inputColors.borderNormal;
  }

  Color _resolvedTextColor(AppColorScheme colors) {
    if (_isDisabled) return colors.forgroundColors.neutral.withValues(alpha: 0.4);
    return colors.forgroundColors.neutral;
  }
}