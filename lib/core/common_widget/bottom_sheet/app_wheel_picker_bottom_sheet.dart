// app_wheel_picker_bottom_sheet.dart

import 'package:cash_log_app/core/common_widget/bottom_sheet/app_bottom_sheet_navigation.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

class AppWheelColumn {
  final List<String> items;
  final int initialIndex;

  const AppWheelColumn({
    required this.items,
    this.initialIndex = 0,
  });
}

class AppWheelPickerBottomSheet extends StatefulWidget {
  final String title;
  final String buttonLabel;
  final List<AppWheelColumn> columns;
  final ValueChanged<List<int>>? onConfirm;

  const AppWheelPickerBottomSheet({
    super.key,
    required this.title,
    required this.buttonLabel,
    required this.columns,
    this.onConfirm,
  });

  static Future<void> show({
    required BuildContext context,
    required String title,
    required String buttonLabel,
    required List<AppWheelColumn> columns,
    ValueChanged<List<int>>? onConfirm,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => AppWheelPickerBottomSheet(
        title: title,
        buttonLabel: buttonLabel,
        columns: columns,
        onConfirm: onConfirm,
      ),
    );
  }

  @override
  State<AppWheelPickerBottomSheet> createState() =>
      _AppWheelPickerBottomSheetState();
}

class _AppWheelPickerBottomSheetState
    extends State<AppWheelPickerBottomSheet> {
  late List<FixedExtentScrollController> _controllers;
  late List<int> _selectedIndices;

  static const double _itemHeight = 38.0;
  static const int _visibleItems = 5;

  @override
  void initState() {
    super.initState();
    _selectedIndices =
        widget.columns.map((c) => c.initialIndex).toList();
    _controllers = widget.columns.map((c) {
      return FixedExtentScrollController(initialItem: c.initialIndex);
    }).toList();
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _onConfirm() {
    Navigator.pop(context);
    widget.onConfirm?.call(_selectedIndices);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Container(
      decoration: BoxDecoration(
        color: colors.backgroundColors.normal,
        borderRadius:
        BorderRadius.vertical(top: Radius.circular(AppRadius.r20)),
      ),
      padding: EdgeInsets.only(
        bottom: AppSpacing.s12 + MediaQuery.of(context).padding.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: AppSpacing.s8),
          AppBottomSheetNavigation(
            title: widget.title,
            onClose: () => Navigator.pop(context),
          ),
          SizedBox(height: AppSpacing.s8),
          // ── 휠 ──
          SizedBox(
            height: _itemHeight * _visibleItems,
            child: Stack(
              children: [
                // 선택 영역 하이라이트
                Row(
                  children: List.generate(widget.columns.length, (colIndex) {
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: colIndex == 0 ? AppSpacing.s20 : AppSpacing.s4,
                          right: colIndex == widget.columns.length - 1 ? AppSpacing.s20 : AppSpacing.s4,
                        ),
                        child: Center(
                          child: Container(
                            height: _itemHeight,
                            decoration: BoxDecoration(
                              color: colors.surfaceColors.neutralSubtlest,
                              borderRadius: BorderRadius.circular(AppRadius.r10),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                // 휠 컬럼들
                Row(
                  children: List.generate(widget.columns.length, (colIndex) {
                    final column = widget.columns[colIndex];
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: colIndex < widget.columns.length - 1 ? AppSpacing.s4 : 0,
                          left: colIndex > 0 ? AppSpacing.s4 : 0,
                        ),
                        child: ListWheelScrollView.useDelegate(
                          controller: _controllers[colIndex],
                          itemExtent: _itemHeight,
                          perspective: 0.003,
                          diameterRatio: 2.5,
                          physics: const FixedExtentScrollPhysics(),
                          onSelectedItemChanged: (index) {
                            setState(() {
                              _selectedIndices[colIndex] = index;
                            });
                          },
                          childDelegate: ListWheelChildBuilderDelegate(
                            childCount: column.items.length,
                            builder: (context, index) {
                              final isSelected =
                                  _selectedIndices[colIndex] == index;
                              return Center(
                                child: Text(
                                  column.items[index],
                                  style: AppTypography.label1Regular.copyWith(
                                    color: isSelected
                                        ? colors.forgroundColors.neutral
                                        : colors.forgroundColors.neutralSubtler,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                // 상단 그라데이션
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: _itemHeight,
                  child: IgnorePointer(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            colors.gradientColors.normal100,
                            colors.gradientColors.normal0.withValues(alpha: 0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                // 하단 그라데이션
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: _itemHeight,
                  child: IgnorePointer(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            colors.backgroundColors.normal,
                            colors.gradientColors.normal0.withValues(alpha: 0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.s16),
          // ── 버튼 ──
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
            child: AppButton(
              onPressed: _onConfirm,
              type: AppButtonType.primary,
              size: ButtonSize.xl,
              isFullWidth: true,
              label: widget.buttonLabel,
            ),
          ),
        ],
      ),
    );
  }
}