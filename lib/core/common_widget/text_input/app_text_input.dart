import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' as services;


enum TextInputType { basic, prefixSuffix, password, search }

class AppTextInput extends StatefulWidget {
  final TextInputType type;
  final Widget? label;
  final String? hint;
  final double? height;
  final String? infoMessage;
  final String? errorText;
  final bool readOnly;
  final bool enabled;
  final bool? isSuccess;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final bool showDeleteIcon;
  final Widget? suffixButton;
  final Widget? prefixIcon;
  final List<services.TextInputFormatter>? inputFormatters;
  final services.TextInputType? keyboardType;
  final bool isInCard;

  const AppTextInput({
    super.key,
    this.type = TextInputType.basic,
    this.label,
    this.hint,
    this.height,
    this.infoMessage,
    this.isSuccess,
    this.errorText,
    this.readOnly = false,
    this.enabled = true,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onSubmitted,
    this.prefixWidget,
    this.suffixWidget,
    this.prefixIcon,
    this.showDeleteIcon = true,
    this.suffixButton,
    this.inputFormatters,
    this.keyboardType,
    this.isInCard = false,
  });

  @override
  State<AppTextInput> createState() => _AppTextInputState();
}

class _AppTextInputState extends State<AppTextInput> {
  late FocusNode _focusNode;
  late TextEditingController _controller;
  bool _isFocused = false;
  bool _obscureText = true;

  bool get _hasText => _controller.text.isNotEmpty;
  bool get _isError => widget.errorText != null;
  bool get _isDisabled => !widget.enabled;
  bool get _isReadOnly => widget.readOnly;
  bool get _isPassword => widget.type == TextInputType.password;
  bool get _isSearch => widget.type == TextInputType.search;
  bool get _isPrefixSuffix => widget.type == TextInputType.prefixSuffix;
  bool get _hasPrefix => widget.prefixIcon != null || widget.prefixWidget != null || _isSearch;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _controller = widget.controller ?? TextEditingController();
    _focusNode.addListener(() {
      setState(() => _isFocused = _focusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    if (widget.focusNode == null) _focusNode.dispose();
    if (widget.controller == null) _controller.dispose();
    super.dispose();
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
          child: _buildInput(colors),
        ),
        if (widget.errorText != null || widget.infoMessage != null) ...[
          const SizedBox(height: AppSpacing.s6),
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.s2),
            child: _buildMessage(colors, isError: _isError),
          ),
        ],
      ],
    );
  }

  Widget _buildInput(AppColorScheme colors) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.r10 + 2),
        border: Border.all(
          color: _isFocused && !_isError ? colors.inputColors.outlineFocused : Colors.transparent,
          width: 2,
        ),
      ),
      child: Container(
        height: widget.height ?? 48,
        decoration: BoxDecoration(
          color: _resolvedBackgroundColor(colors),
          borderRadius: BorderRadius.circular(AppRadius.r10),
          border: Border.all(color: _resolvedBorderColor(colors)),
        ),
        child: Row(
          children: [
            _buildPrefix(colors),
            _buildTextField(colors),
            _buildSuffix(colors),
          ],
        ),
      ),
    );
  }

  Widget _buildPrefix(AppColorScheme colors) {
    if (_isSearch) {
      return Padding(
        padding: const EdgeInsets.only(left: AppSpacing.s12),
        child: Icon(
          FluentIcons.search_24_regular,
          color: colors.forgroundColors.neutralSubtle,
          size: AppIconSize.icon20,
        ),
      );
    }
    if (widget.prefixWidget != null) {
      return Padding(
        padding: const EdgeInsets.only(left: AppSpacing.s12),
        child: Opacity(
          opacity: _isDisabled ? 0.4 : 1.0,
          child: widget.prefixWidget,
        ),
      );
    }
    if (widget.prefixIcon != null) {
      return Padding(
        padding: const EdgeInsets.only(left: AppSpacing.s12),
        child: Opacity(
          opacity: _isDisabled ? 0.4 : 1.0,
          child: widget.prefixIcon,
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildTextField(AppColorScheme colors) {
    return Expanded(
      child: TextField(
        cursorColor: colors.forgroundColors.neutralSubtle,
        controller: _controller,
        inputFormatters: widget.inputFormatters,
        focusNode: _focusNode,
        readOnly: _isReadOnly,
        canRequestFocus: !_isReadOnly,
        enabled: !_isDisabled,
        obscureText: _isPassword ? _obscureText : false,
        keyboardType: widget.keyboardType,
        onSubmitted: widget.onSubmitted,
        maxLines: widget.height != null ? null : 1,  // height 있으면 멀티라인
        expands: widget.height != null,               // height 있으면 expand
        textAlignVertical: widget.height != null      // height 있으면 상단 정렬
            ? TextAlignVertical.top
            : TextAlignVertical.center,
        onChanged: (v) {
          setState(() {});
          widget.onChanged?.call(v);
        },
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: AppTypography.label1Regular
              .copyWith(color: colors.forgroundColors.placeholder),
          border: InputBorder.none,
          contentPadding: EdgeInsets.only(
            top: widget.height != null ? AppSpacing.s12 : 0,
            left: _hasPrefix ? AppSpacing.s8 : AppSpacing.s16,
            right: _isReadOnly
                ? AppSpacing.s12
                : _isPrefixSuffix || _isPassword
                ? AppSpacing.s8
                : 0,
          ),
          isDense: true,
        ),
        style: AppTypography.label1Regular.copyWith(
          color: _resolvedTextColor(colors),
        ),
      ),
    );
  }

  Widget _buildSuffix(AppColorScheme colors) {
    final suffixContent = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_hasText && widget.showDeleteIcon && !_isReadOnly && !_isDisabled && _isFocused)
          GestureDetector(
            onTap: () {
              setState(() => _controller.clear());
              widget.onChanged?.call('');
            },
            child: Padding(
              padding: EdgeInsets.only(
                left: _isPassword ? AppSpacing.s8 : 0,
                right: _isPrefixSuffix || _isPassword
                    ? AppSpacing.s8
                    : AppSpacing.s16,
              ),
              child: Icon(
                FluentIcons.dismiss_circle_24_filled,
                color: colors.forgroundColors.neutralSubtlest,
                size: AppIconSize.icon20,
              ),
            ),
          ),
        if (_isPassword)
          GestureDetector(
            onTap: () => setState(() => _obscureText = !_obscureText),
            child: Padding(
              padding: const EdgeInsets.only(right: AppSpacing.s16),
              child: Icon(
                _obscureText
                    ? FluentIcons.eye_off_24_regular
                    : FluentIcons.eye_24_regular,
                color: colors.forgroundColors.neutralSubtle,
                size: AppIconSize.icon20,
              ),
            ),
          ),
        if (widget.suffixWidget != null)
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.s16),
            child: Opacity(
              opacity: _isDisabled ? 0.4 : 1.0,
              child: widget.suffixWidget,
            ),
          ),
        if (widget.suffixButton != null)
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.s16),
            child: widget.suffixButton,
          ),
      ],
    );

    // height가 있을 때 우측 상단 고정
    if (widget.height != null) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.s12),
            child: suffixContent,
          ),
        ],
      );
    }

    return suffixContent;
  }

  Widget _buildMessage(AppColorScheme colors, {required bool isError}) {
    final Color messageColor = isError
        ? colors.forgroundColors.negative
        : widget.isSuccess == true
        ? colors.forgroundColors.positive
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
    if (_isSearch) {
      return _isFocused
          ? colors.surfaceColors.normal
          : colors.surfaceColors.neutralSubtlest;
    }
    if (widget.isInCard) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      return isDark
          ? colors.inputColors.fillSurface
          : colors.inputColors.fillNormal;
    }
    return colors.inputColors.fillNormal;
  }

  Color _resolvedBorderColor(AppColorScheme colors) {
    if (_isSearch) {
      return _isFocused ? colors.inputColors.borderFocused : Colors.transparent;
    }
    if (_isError) return colors.inputColors.borderError;
    if (_isFocused) return colors.inputColors.borderFocused;
    return colors.inputColors.borderNormal;
  }

  Color _resolvedTextColor(AppColorScheme colors) {
    if (_isDisabled) return colors.forgroundColors.neutralSubtle.withValues(alpha: 0.4);
    return colors.forgroundColors.neutralSubtle;
  }
}