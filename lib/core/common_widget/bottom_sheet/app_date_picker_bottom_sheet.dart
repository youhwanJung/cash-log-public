// app_date_picker_bottom_sheet.dart

import 'package:cash_log_app/core/common_widget/bottom_sheet/app_bottom_sheet_navigation.dart';
import 'package:cash_log_app/core/common_widget/bottom_sheet/app_wheel_picker_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

class AppDatePickerBottomSheet extends StatefulWidget {
  final String title;
  final String buttonLabel;
  final bool multiSelect;
  final DateTime? initialDate;
  final DateTime? initialRangeStart;
  final DateTime? initialRangeEnd;
  final ValueChanged<DateTime>? onSingleConfirm;
  final ValueChanged<(DateTime, DateTime)>? onRangeConfirm;

  const AppDatePickerBottomSheet({
    super.key,
    required this.title,
    required this.buttonLabel,
    this.multiSelect = false,
    this.initialDate,
    this.initialRangeStart,
    this.initialRangeEnd,
    this.onSingleConfirm,
    this.onRangeConfirm,
  });

  static Future<void> show({
    required BuildContext context,
    required String title,
    required String buttonLabel,
    bool multiSelect = false,
    DateTime? initialDate,
    DateTime? initialRangeStart,
    DateTime? initialRangeEnd,
    ValueChanged<DateTime>? onSingleConfirm,
    ValueChanged<(DateTime, DateTime)>? onRangeConfirm,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => AppDatePickerBottomSheet(
        title: title,
        buttonLabel: buttonLabel,
        multiSelect: multiSelect,
        initialDate: initialDate,
        initialRangeStart: initialRangeStart,
        initialRangeEnd: initialRangeEnd,
        onSingleConfirm: onSingleConfirm,
        onRangeConfirm: onRangeConfirm,
      ),
    );
  }

  @override
  State<AppDatePickerBottomSheet> createState() =>
      _AppDatePickerBottomSheetState();
}

class _AppDatePickerBottomSheetState extends State<AppDatePickerBottomSheet> {
  late DateTime _focusedMonth;

  // 단일
  DateTime? _selectedDate;

  // 범위
  DateTime? _rangeStart;
  DateTime? _rangeEnd;

  @override
  void initState() {
    super.initState();
    _focusedMonth = widget.initialDate ?? widget.initialRangeStart ?? DateTime.now();
    _selectedDate = widget.initialDate;
    _rangeStart = widget.initialRangeStart;
    _rangeEnd = widget.initialRangeEnd;
  }

  void _prevMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1);
    });
  }

  void _onDayTap(DateTime date) {
    setState(() {
      if (widget.multiSelect) {
        if (_rangeStart == null || (_rangeStart != null && _rangeEnd != null)) {
          _rangeStart = date;
          _rangeEnd = null;
        } else {
          if (date.isBefore(_rangeStart!)) {
            _rangeEnd = _rangeStart;
            _rangeStart = date;
          } else if (_isSameDay(date, _rangeStart!)) {
            _rangeStart = null;
          } else {
            _rangeEnd = date;
          }
        }
      } else {
        _selectedDate = date;
      }
    });
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool _isRangeStart(DateTime date) =>
      _rangeStart != null && _isSameDay(date, _rangeStart!);

  bool _isRangeEnd(DateTime date) =>
      _rangeEnd != null && _isSameDay(date, _rangeEnd!);

  bool _isInRange(DateTime date) {
    if (_rangeStart == null || _rangeEnd == null) return false;
    return date.isAfter(_rangeStart!) && date.isBefore(_rangeEnd!);
  }

  bool _isSelected(DateTime date) =>
      _selectedDate != null && _isSameDay(_selectedDate!, date);

  bool _isToday(DateTime date) => _isSameDay(date, DateTime.now());

  List<DateTime?> _buildCalendarDays() {
    final firstDay = DateTime(_focusedMonth.year, _focusedMonth.month, 1);
    final lastDay = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0);
    final startOffset = firstDay.weekday % 7;
    final days = <DateTime?>[];
    for (int i = 0; i < startOffset; i++) {
      days.add(null);
    }
    for (int i = 1; i <= lastDay.day; i++) {
      days.add(DateTime(_focusedMonth.year, _focusedMonth.month, i));
    }
    return days;
  }

  void _onConfirm() {
    Navigator.pop(context);
    if (widget.multiSelect) {
      if (_rangeStart != null && _rangeEnd != null) {
        widget.onRangeConfirm?.call((_rangeStart!, _rangeEnd!));
      }
    } else if (_selectedDate != null) {
      widget.onSingleConfirm?.call(_selectedDate!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final days = _buildCalendarDays();

    return Container(
      decoration: BoxDecoration(
        color: colors.backgroundColors.normal,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.r20)),
      ),
      padding: EdgeInsets.only(
        bottom: AppSpacing.s12 + MediaQuery.of(context).padding.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: AppSpacing.s6),
          AppBottomSheetNavigation(
            title: widget.title,
            onClose: () => Navigator.pop(context),
          ),
          SizedBox(height: AppSpacing.s8),
          // ── 월 이동 ──
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppGhostIcon(
                  onPressed: _prevMonth,
                  type: AppGhostIconType.secondary,
                  size: AppGhostIconSize.lg,
                  isLoading: false,
                  icon: FluentIcons.chevron_left_24_regular,
                ),
                GestureDetector(
                  onTap: () {
                    final currentYear = _focusedMonth.year;
                    final currentMonth = _focusedMonth.month;
                    const startYear = 2000;

                    AppWheelPickerBottomSheet.show(
                      context: context,
                      title: '년/월 선택',
                      buttonLabel: '확인',
                      columns: [
                        AppWheelColumn(
                          items: List.generate(50, (i) => '${startYear + i}'),
                          initialIndex: currentYear - startYear,
                        ),
                        AppWheelColumn(
                          items: List.generate(12, (i) => (i + 1).toString().padLeft(2, '0')),
                          initialIndex: currentMonth - 1,
                        ),
                      ],
                      onConfirm: (indices) {
                        setState(() {
                          _focusedMonth = DateTime(startYear + indices[0], indices[1] + 1);
                        });
                      },
                    );
                  },
                  child: Row(
                    children: [
                      Text(
                        '${_focusedMonth.year}.${_focusedMonth.month.toString().padLeft(2, '0')}',
                        style: AppTypography.h3Bold.copyWith(
                          color: colors.forgroundColors.neutral,
                        ),
                      ),
                      SizedBox(width: AppSpacing.s4),
                      Icon(
                        FluentIcons.chevron_down_24_regular,
                        size: AppIconSize.icon16,
                        color: colors.forgroundColors.neutralSubtler,
                      ),
                    ],
                  ),
                ),
                AppGhostIcon(
                  onPressed: _nextMonth,
                  type: AppGhostIconType.secondary,
                  size: AppGhostIconSize.lg,
                  isLoading: false,
                  icon: FluentIcons.chevron_right_24_regular,
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.s24),
          // ── 요일 헤더 ──
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
            child: Row(
              children: ['일', '월', '화', '수', '목', '금', '토'].map((day) {
                return Expanded(
                  child: Center(
                    child: Text(
                      day,
                      style: AppTypography.c1Regular.copyWith(
                        color: colors.forgroundColors.neutralSubtler,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: AppSpacing.s12),
          // ── 날짜 그리드 ──
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.s20),
            child: GridView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                childAspectRatio: 1,
              ),
              itemCount: days.length,
              itemBuilder: (context, index) {
                final date = days[index];
                if (date == null) return const SizedBox.shrink();

                final isToday = _isToday(date);

                if (widget.multiSelect) {
                  final isStart = _isRangeStart(date);
                  final isEnd = _isRangeEnd(date);
                  final inRange = _isInRange(date);
                  final isEdge = isStart || isEnd;

                  return GestureDetector(
                    onTap: () => _onDayTap(date),
                    child: Stack(
                      children: [
                        // 범위 배경
                        if (inRange)
                          Positioned.fill(
                            child: Center(
                              child: Container(
                                height: 36,
                                color: colors.surfaceColors.primarySubtle,
                              ),
                            ),
                          ),
                        if (isStart && _rangeEnd != null)
                          Positioned.fill(
                            child: Center(
                              child: Row(
                                children: [
                                  Expanded(child: Container(color: Colors.transparent)),
                                  Expanded(
                                    child: Container(
                                      height: 36,
                                      color: colors.surfaceColors.primarySubtle,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        if (isEnd)
                          Positioned.fill(
                            child: Center(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 36,
                                      color: colors.surfaceColors.primarySubtle,
                                    ),
                                  ),
                                  Expanded(child: Container(color: Colors.transparent)),
                                ],
                              ),
                            ),
                          ),
                        // 날짜 셀
                        Center(
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: isEdge
                                  ? colors.forgroundColors.primary
                                  : Colors.transparent,
                            ),
                            child: Center(
                              child: Text(
                                '${date.day}',
                                style: AppTypography.b1Regular.copyWith(
                                  color: isEdge
                                      ? colors.forgroundColors.inverseStatic
                                      : isToday
                                      ? colors.forgroundColors.primary
                                      : colors.forgroundColors.neutralSubtle,
                                  fontWeight: isToday && !isEdge ? FontWeight.bold : null,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                // 단일 선택
                final isSelected = _isSelected(date);
                return GestureDetector(
                  onTap: () => _onDayTap(date),
                  child: Center(
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: isSelected
                            ? colors.forgroundColors.primary
                            : Colors.transparent,
                      ),
                      child: Center(
                        child: Text(
                          '${date.day}',
                          style: AppTypography.b1Regular.copyWith(
                            color: isSelected
                                ? colors.forgroundColors.inverseStatic
                                : isToday
                                ? colors.forgroundColors.primary
                                : colors.forgroundColors.neutralSubtle,
                            fontWeight: isToday && !isSelected ? FontWeight.bold : null,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: AppSpacing.s12),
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