import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

/// 라디오 상태
enum AppRadioState { unselected, selected }

/// 커스텀 체크마커 위젯
class AppRadio extends StatefulWidget {
  final String? label;
  final bool readOnly;
  final bool enabled;
  final AppRadioState? value;
  final ValueChanged<AppRadioState>? onChanged;

  const AppRadio({
    super.key,
    this.label,
    this.readOnly = false,
    this.enabled = true,
    this.value,
    this.onChanged,
  });

  @override
  State<AppRadio> createState() => _AppRadioState();
}

class _AppRadioState extends State<AppRadio> {
  late AppRadioState _value;
  bool _isPressed = false;

  bool get _isDisabled => !widget.enabled;

  bool get _isReadOnly => widget.readOnly;

  bool get _isSelected => _value == AppRadioState.selected;

  @override
  void initState() {
    super.initState();
    _value = widget.value ?? AppRadioState.unselected;
  }

  @override
  void didUpdateWidget(AppRadio oldWidget) {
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
      _value = _value == AppRadioState.selected
          ? AppRadioState.unselected
          : AppRadioState.selected;
      widget.onChanged?.call(_value);
    });
  }

  /// 배경 색상 계산
  Color _calculateBackgroundColor(AppColorScheme colors, bool isFilled) {
    if (_isDisabled || _isReadOnly) {
      if (isFilled) {
        return colors.selectionColors.fillSelected.withOpacity(0.4);
      } else {
        return colors.selectionColors.fillDisabled;
      }
    }

    // Normal 상태
    return isFilled
        ? colors.selectionColors.fillSelected
        : colors.selectionColors.fillNormal;
  }

  ///  라디오 원 빌드
  Widget _buildInnerCircle(AppColorScheme colors) {
    if (!_isSelected) {
      // 선택 안 됐으면 내부 원 없음
      return const SizedBox.shrink();
    }

    Color circleColor = colors.selectionColors.fgSelectedInverse;

    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: circleColor,
      ),
    );
  }

  /// 라디오 박스 빌드
  Widget _buildBox(AppColorScheme colors) {
    final bool isFilled = _isSelected;

    final bgColor = _calculateBackgroundColor(colors, isFilled);

    final border = !isFilled
        ? Border.all(
            color: colors.borderColors.neutralStrong,
            width: 1,
          )
        : null;

    final overlayColor = isFilled
        ? colors.interactionlayerColors.light.withValues(alpha: 0.12)
        : colors.interactionlayerColors.dark.withValues(alpha: 0.04);

    return SizedBox(
      width: 20,
      height: 20,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
              border: border,
            ),
          ),
          // 2. 눌림 오버레이
          if (_isPressed)
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: overlayColor,
              ),
            ),
          Center(child: _buildInnerCircle(colors)),
        ],
      ),
    );
  }

  /// 라벨 텍스트 스타일 계산
  TextStyle _buildLabelStyle(AppColorScheme colors) {

    Color baseColor = colors.forgroundColors.neutral;


    if (_isDisabled) {
      baseColor = baseColor.withValues(alpha: 0.4);
    }

    return AppTypography.label1Regular.copyWith(color: baseColor);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Listener(
      onPointerDown: (_) => !_isDisabled && !_isReadOnly
          ? setState(() => _isPressed = true)
          : null,
      onPointerUp: (_) => !_isDisabled && !_isReadOnly
          ? setState(() => _isPressed = false)
          : null,
      onPointerCancel: (_) => !_isDisabled && !_isReadOnly
          ? setState(() => _isPressed = false)
          : null,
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
