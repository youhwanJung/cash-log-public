import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum AmountInputState { defaultState, focused, disabled, error }

class AppAmountInput extends StatefulWidget {
  final int value;
  final ValueChanged<int>? onChanged;
  final bool enabled;
  final bool isLocked;
  final bool isError;
  final TextEditingController? controller;
  final FocusNode? focusNode;

  const AppAmountInput({
    super.key,
    this.value = 0,
    this.onChanged,
    this.enabled = true,
    this.isLocked = false,
    this.isError = false,
    this.controller,
    this.focusNode,
  });

  @override
  State<AppAmountInput> createState() => _AppAmountInputState();
}

class _AppAmountInputState extends State<AppAmountInput> {
  late FocusNode _focusNode;
  late TextEditingController _controller;
  bool _isFocused = false;

  bool get _hasValue => _controller.text.isNotEmpty;
  bool get _isDisabled => !widget.enabled;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _controller = widget.controller ?? TextEditingController(
      text: widget.value == 0 ? '' : widget.value.toString(),
    );
    _focusNode.addListener(() {
      setState(() => _isFocused = _focusNode.hasFocus);
    });
  }

  @override
  void didUpdateWidget(AppAmountInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value && widget.controller == null) {
      final newText = widget.value == 0 ? '' : widget.value.toString();
      if (_controller.text != newText) {
        _controller.text = newText;
        _controller.selection = TextSelection.collapsed(offset: _controller.text.length);
      }
    }
  }

  @override
  void dispose() {
    if (widget.focusNode == null) _focusNode.dispose();
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  Color _resolvedUnderlineColor(AppColorScheme colors) {
    if (widget.isError) return colors.inputColors.borderError;
    if (widget.isLocked) return colors.inputColors.borderNormal;
    if (_isFocused) return colors.inputColors.borderFocused;
    return colors.inputColors.borderNormal;
  }

  Color _resolvedTextColor(AppColorScheme colors) {
    if (_isDisabled) return colors.forgroundColors.neutral.withValues(alpha: 0.4);
    if (_hasValue) return colors.forgroundColors.neutral;
    return colors.forgroundColors.placeholder;
  }

  double _calcWidth() {
    final text = _controller.text.isEmpty ? '0' : _controller.text;
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: AppTypography.label1Regular),
      textDirection: TextDirection.ltr,
    )..layout();
    return textPainter.width.clamp(40.0, 80.0);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: _calcWidth(),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: _resolvedUnderlineColor(colors),
                width: 1.5,
              ),
            ),
          ),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            enabled: !_isDisabled,
            readOnly: widget.isLocked,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textAlign: TextAlign.right,
            onChanged: (v) {
              setState(() {});
              widget.onChanged?.call(int.tryParse(v) ?? 0);
            },
            decoration: InputDecoration(
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
              hintText: '0',
              hintStyle: AppTypography.label1Regular.copyWith(
                color: colors.forgroundColors.placeholder,
              ),
            ),
            style: AppTypography.label1Regular.copyWith(
              color: _resolvedTextColor(colors),
            ),
          ),
        ),
        SizedBox(width: AppSpacing.s4),
        Text(
          '원',
          style: AppTypography.label1Regular.copyWith(
            color: colors.forgroundColors.neutralSubtler,
          ),
        ),
      ],
    );
  }
}