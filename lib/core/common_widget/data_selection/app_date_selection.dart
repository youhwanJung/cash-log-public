// app_date_selection.dart

import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_response_dto.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

enum CalendarDayItemType { defaultType, today, selected, disabled }

class AppDateSelection extends StatefulWidget {
  final List<AppDateSelectionResource> items;
  final double minItemWidth;
  final void Function(int index)? onDateSelected;

  const AppDateSelection({
    super.key,
    required this.items,
    this.minItemWidth = 48,
    this.onDateSelected,
  });

  @override
  State<AppDateSelection> createState() => _AppDateSelectionState();
}

class _AppDateSelectionState extends State<AppDateSelection> {
  int? _selectedIndex;

  @override
  void initState() {
    super.initState();

    int todayIndex = widget.items.indexWhere(
          (item) => item.type == CalendarDayItemType.today,
    );

    if (todayIndex != -1) {
      _selectedIndex = todayIndex;
    } else {
      int selectedIndex = widget.items.indexWhere(
            (item) => item.type == CalendarDayItemType.selected,
      );
      _selectedIndex = selectedIndex != -1 ? selectedIndex : null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalMinWidth = widget.minItemWidth * widget.items.length;
    final screenWidth = MediaQuery.of(context).size.width;
    final needsScroll = totalMinWidth > screenWidth;

    final row = Row(
      mainAxisAlignment: needsScroll
          ? MainAxisAlignment.start
          : MainAxisAlignment.spaceBetween,
      children: widget.items.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        final isDisabled = item.type == CalendarDayItemType.disabled;
        final isToday = item.type == CalendarDayItemType.today;

        CalendarDayItemType resolvedType;
        if (isDisabled) {
          resolvedType = CalendarDayItemType.disabled;
        } else if (_selectedIndex == index) {
          resolvedType = CalendarDayItemType.selected;
        } else if (isToday) {
          resolvedType = CalendarDayItemType.today;
        } else {
          resolvedType = CalendarDayItemType.defaultType;
        }
        final child = AppDateSelectionResource(
          day: item.day,
          dayOfWeek: item.dayOfWeek,
          items: item.items,
          type: resolvedType,
          onPressed: isDisabled
              ? null
              : () {
            setState(() => _selectedIndex = index);
            widget.onDateSelected?.call(index);
          },
        );

        return needsScroll
            ? SizedBox(width: widget.minItemWidth, child: child)
            : Expanded(child: child);
      }).toList(),
    );

    return needsScroll
        ? SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: row,
    )
        : row;
  }
}

class AppDateSelectionResource extends StatelessWidget {
  final int day;
  final String dayOfWeek;
  final List<ExpenseResponseDto>? items;
  final CalendarDayItemType type;
  final VoidCallback? onPressed;

  const AppDateSelectionResource({
    super.key,
    required this.day,
    required this.dayOfWeek,
    this.items,
    this.type = CalendarDayItemType.defaultType,
    this.onPressed,
  });

  int get _totalAmount {
    if (items == null || items!.isEmpty) return 0;
    return items!.fold(0, (sum, e) => sum + (e.totalAmount ?? 0));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    final isSelected = type == CalendarDayItemType.selected;
    final isToday = type == CalendarDayItemType.today;
    final isDisabled = type == CalendarDayItemType.disabled;

    final Color dayOfWeekColor = isDisabled
        ? colors.forgroundColors.neutralSubtler.withValues(alpha: 0.4)
        : colors.forgroundColors.neutralSubtler;

    final Color numberColor = isSelected
        ? colors.forgroundColors.inverseStatic
        : isDisabled
        ? colors.forgroundColors.neutralSubtle.withValues(alpha: 0.4)
        : colors.forgroundColors.neutralSubtle;

    final Color amountColor = isDisabled
        ? colors.forgroundColors.neutralSubtlest.withValues(alpha: 0.4)
        : colors.forgroundColors.neutralSubtlest;

    final Color circleBg = isSelected
        ? colors.forgroundColors.primary
        : isToday
        ? colors.surfaceColors.primarySubtle
        : Colors.transparent;

    final formatter = NumberFormat('#,###');

    return GestureDetector(
      onTap: isDisabled ? null : onPressed,
      child: Opacity(
        opacity: isDisabled ? 0.4 : 1.0,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              dayOfWeek,
              style: AppTypography.label4Regular.copyWith(color: dayOfWeekColor),
            ),
            SizedBox(height: AppSpacing.s4),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: circleBg == Colors.transparent ? null : circleBg,
              ),
              alignment: Alignment.center,
              child: Text(
                '$day',
                style: AppTypography.label1Regular.copyWith(color: numberColor),
              ),
            ),
            SizedBox(height: AppSpacing.s4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s4),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Text(
                  _totalAmount > 0 ? "-${formatter.format(_totalAmount)}" : '',
                  style: AppTypography.c2Regular.copyWith(color: amountColor),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}