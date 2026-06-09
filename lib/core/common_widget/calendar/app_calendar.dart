// app_calendar.dart

import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:flutter/material.dart';

class AppCalendar extends StatefulWidget {
  final bool multiSelect;
  final DateTime? initialDate;
  final DateTime? initialRangeStart;
  final DateTime? initialRangeEnd;
  final Map<int, int>? dayAmounts;
  final ValueChanged<DateTime>? onSingleChanged;
  final ValueChanged<(DateTime, DateTime)>? onRangeChanged;

  const AppCalendar({
    super.key,
    this.multiSelect = false,
    this.initialDate,
    this.initialRangeStart,
    this.initialRangeEnd,
    this.dayAmounts,
    this.onSingleChanged,
    this.onRangeChanged,
  });

  @override
  State<AppCalendar> createState() => _AppCalendarState();
}

class _AppCalendarState extends State<AppCalendar> {
  late DateTime _focusedMonth;
  DateTime? _selectedDate;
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

  @override
  void didUpdateWidget(AppCalendar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialDate != widget.initialDate) {
      setState(() {
        _focusedMonth = widget.initialDate ?? DateTime.now();
        _selectedDate = null;
      });
    }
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
        if (_rangeStart != null && _rangeEnd != null) {
          widget.onRangeChanged?.call((_rangeStart!, _rangeEnd!));
        }
      } else {
        _selectedDate = date;
        widget.onSingleChanged?.call(date);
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

  String _formatAmount(int amount) {
    final formatted = amount.abs().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]},',
    );
    return amount < 0 ? '-$formatted' : formatted;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final days = _buildCalendarDays();
    final hasAmounts = widget.dayAmounts != null;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ── 요일 헤더 ──
        Row(
          children: ['일', '월', '화', '수', '목', '금', '토'].map((day) {
            return Expanded(
              child: Center(
                child: Text(
                  day,
                  style: AppTypography.c2Medium.copyWith(
                    color: colors.forgroundColors.neutralSubtlest,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        SizedBox(height: AppSpacing.s12),
        // ── 날짜 그리드 ──
        GridView.builder(
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            childAspectRatio: hasAmounts ? 0.822 : 1,
          ),
          itemCount: days.length,
          itemBuilder: (context, index) {
            final date = days[index];
            if (date == null) return const SizedBox.shrink();

            final isToday = _isToday(date);
            final amount = widget.dayAmounts?[date.day];

            if (widget.multiSelect) {
              final isStart = _isRangeStart(date);
              final isEnd = _isRangeEnd(date);
              final inRange = _isInRange(date);
              final isEdge = isStart || isEnd;

              return GestureDetector(
                onTap: () => _onDayTap(date),
                child: Stack(
                  children: [
                    if (inRange)
                      Positioned.fill(
                        child: Center(
                          child: Container(
                            height: 26,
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
                                  height: 26,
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
                                  height: 26,
                                  color: colors.surfaceColors.primarySubtle,
                                ),
                              ),
                              Expanded(child: Container(color: Colors.transparent)),
                            ],
                          ),
                        ),
                      ),
                    Center(
                      child: Container(
                        width: 26,
                        height: 26,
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

            final isSelected = _isSelected(date);
            return GestureDetector(
              onTap: () => _onDayTap(date),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected
                          ? colors.forgroundColors.primary
                          : Colors.transparent,
                    ),
                    child: Center(
                      child: Text(
                        '${date.day}',
                        style: AppTypography.label1Regular.copyWith(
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
                  if (amount != null && amount != 0) ...[
                    SizedBox(height: AppSpacing.s2),
                    Text(
                      _formatAmount(amount),
                      style: AppTypography.c3Regular.copyWith(
                        color: colors.forgroundColors.neutralSubtlest,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ] else if (hasAmounts) ...[
                    SizedBox(height: AppSpacing.s2),
                    Text(
                      '',
                      style: AppTypography.c3Regular,
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}