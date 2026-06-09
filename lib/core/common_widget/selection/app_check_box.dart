import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

/// 체크박스 상태
enum AppCheckboxState { unselected, selected }

/// 커스텀 체크박스 위젯
class AppCheckbox extends StatefulWidget {
  final String? label;
  final bool readOnly;
  final bool enabled;
  final bool indeterminate;
  final AppCheckboxState? value;
  final ValueChanged<AppCheckboxState>? onChanged;

  const AppCheckbox({
    super.key,
    this.label,
    this.readOnly = false,
    this.enabled = true,
    this.value,
    this.indeterminate = false,
    this.onChanged,
  });

  @override
  State<AppCheckbox> createState() => _AppCheckboxState();
}

class _AppCheckboxState extends State<AppCheckbox> {
  late AppCheckboxState _value; // 내부 상태
  bool _isPressed = false;      // 눌림 상태

  bool get _isDisabled => !widget.enabled;
  bool get _isReadOnly => widget.readOnly;
  bool get _isSelected => _value == AppCheckboxState.selected;

  @override
  void didUpdateWidget(AppCheckbox oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != null && widget.value != oldWidget.value) {
      setState(() {
        _value = widget.value!;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _value = widget.value ?? AppCheckboxState.unselected;
  }

  /// 체크박스 토글 처리
  void _handleTap() {
    if (_isDisabled || _isReadOnly) return;

    setState(() {
      _value = _value == AppCheckboxState.selected
          ? AppCheckboxState.unselected
          : AppCheckboxState.selected;
      widget.onChanged?.call(_value);
    });
  }

  /// 배경 색상 계산
  Color _calculateBackgroundColor(AppColorScheme colors, bool isFilled) {
    if (_isDisabled || _isReadOnly) {
      return isFilled
          ? colors.selectionColors.fillSelected.withOpacity(0.4)
          : colors.interactionlayerColors.dark.withValues(alpha: 0.04);
    }
    return isFilled
        ? colors.selectionColors.fillSelected
        : colors.selectionColors.fillNormal;
  }

  /// 체크박스 아이콘 빌드
  Widget _buildIcon(AppColorScheme colors) {
    if ((_isReadOnly || _isDisabled) && !_isSelected && !widget.indeterminate) {
      return const SizedBox.shrink();
    }

    if (widget.indeterminate) {
      return Icon(
        FluentIcons.subtract_24_regular,
        size: AppIconSize.icon14,
        color: colors.selectionColors.fgSelectedInverse,
      );
    }

    return Icon(
      FluentIcons.checkmark_24_filled,
      size: AppIconSize.icon14,
      color: _isSelected
          ? colors.selectionColors.fgSelectedInverse
          : colors.selectionColors.fgNormal,
    );
  }

  /// 체크박스 박스 빌드
  Widget _buildBox(AppColorScheme colors) {
    final bool isFilled = _isSelected;

    final bgColor = _calculateBackgroundColor(colors, isFilled);
    final overlayColor = isFilled
        ? colors.interactionlayerColors.light.withValues(alpha: 0.12)
        : colors.interactionlayerColors.dark.withValues(alpha: 0.04);

    final border = isFilled
        ? null
        : Border.all(
      color: colors.borderColors.neutralStrong,
      width: 1,
    );

    return SizedBox(
      width: 20,
      height: 20,
      child: Stack(
        children: [
          // 1. 배경 + 테두리
          Container(
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(AppRadius.r6),
              border: border,
            ),
          ),
          // 2. 눌림 오버레이
          if (_isPressed)
            Container(
              decoration: BoxDecoration(
                color: overlayColor,
                borderRadius: BorderRadius.circular(AppRadius.r6),
              ),
            ),
          // 3. 체크 또는 대시 아이콘
          Center(child: _buildIcon(colors)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Listener(
      onPointerDown: (_) => !_isDisabled && !_isReadOnly ? setState(() => _isPressed = true) : null,
      onPointerUp: (_) => !_isDisabled && !_isReadOnly ? setState(() => _isPressed = false) : null,
      onPointerCancel: (_) => !_isDisabled && !_isReadOnly ? setState(() => _isPressed = false) : null,
      child: GestureDetector(
        onTap: _handleTap,
        behavior: HitTestBehavior.opaque,
        child: Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildBox(colors),
            SizedBox(width: AppSpacing.s8),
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
    );
  }
}