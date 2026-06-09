import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

/// 체크마커 상태
enum AppCheckMarkState { unselected, selected }

/// 커스텀 체크마커 위젯
class AppCheckMark extends StatefulWidget {
  final String? label;
  final bool readOnly;
  final bool enabled;
  final AppCheckMarkState? value;
  final ValueChanged<AppCheckMarkState>? onChanged;

  const AppCheckMark({
    super.key,
    this.label,
    this.readOnly = false,
    this.enabled = true,
    this.value,
    this.onChanged,
  });

  @override
  State<AppCheckMark> createState() => _AppCheckMarkState();
}

class _AppCheckMarkState extends State<AppCheckMark> {
  late AppCheckMarkState _value; // 내부 상태
  bool _isPressed = false;      // 눌림 상태

  bool get _isDisabled => !widget.enabled;
  bool get _isReadOnly => widget.readOnly;
  bool get _isSelected => _value == AppCheckMarkState.selected;

  @override
  void initState() {
    super.initState();
    _value = widget.value ?? AppCheckMarkState.unselected;
  }

  @override
  void didUpdateWidget(AppCheckMark oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != null && widget.value != oldWidget.value) {
      setState(() {
        _value = widget.value!;
      });
    }
  }


  /// 체크마커 토글 처리
  void _handleTap() {
    if (_isDisabled || _isReadOnly) return;

    setState(() {
      _value = _value == AppCheckMarkState.selected
          ? AppCheckMarkState.unselected
          : AppCheckMarkState.selected;
      widget.onChanged?.call(_value);
    });
  }

  /// 배경 색상 계산 (pressed 포함)
  Color _calculateBackgroundColor(AppColorScheme colors, bool isFilled, bool isPressed) {
    if (!isPressed) {
      return Colors.transparent;
    }

    return isFilled
        ? colors.interactionlayerColors.indigo.withValues(alpha: 0.04)
        : colors.interactionlayerColors.dark.withValues(alpha: 0.04);
  }

  /// 체크박스 아이콘 빌드
  Widget _buildIcon(AppColorScheme colors) {

    Color baseColor = _isSelected
        ? colors.selectionColors.fgSelectedPrimary
        : colors.selectionColors.fgNormal;

    if (_isDisabled || _isReadOnly) {
      baseColor = baseColor.withValues(alpha: 0.4);
    }

    return Icon(
      FluentIcons.checkmark_24_filled,
      size: AppIconSize.icon16,
      color: baseColor,
    );
  }

  /// 체크박스 박스 빌드
  Widget _buildBox(AppColorScheme colors) {
    final bool isFilled = _isSelected;

    final bgColor = _calculateBackgroundColor(colors, isFilled, _isPressed);

    return SizedBox(
      width: 20,
      height: 20,
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(AppRadius.r6),
        ),
        child: Center(child: _buildIcon(colors)),
      ),
    );
  }

  /// 라벨 텍스트 스타일 계산
  TextStyle _buildLabelStyle(AppColorScheme colors) {
    // 선택 여부에 따라 기본 색상 결정
    Color baseColor = _isSelected
        ? colors.forgroundColors.neutralSubtle
        : colors.forgroundColors.neutralSubtler;

    // Disabled이면 40% 투명 적용
    if (_isDisabled) {
      baseColor = baseColor.withOpacity(0.4);
    }

    return AppTypography.label2Regular.copyWith(color: baseColor);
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
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildBox(colors),
            SizedBox(width: AppSpacing.s8),
            if (widget.label != null)
              Text(
                widget.label!,
                style: _buildLabelStyle(colors),
              ),
          ],
        ),
      ),
    );
  }
}