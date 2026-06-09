import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

enum SettlementSortType {
  name,
  dueDate,
  createAt,
  amount;

  String get label {
    switch (this) {
      case SettlementSortType.name: return '이름순';
      case SettlementSortType.dueDate: return '마감일순';
      case SettlementSortType.createAt: return '최신순';
      case SettlementSortType.amount: return '금액순';
    }
  }

  String get serverCall {
    switch (this) {
      case SettlementSortType.name: return 'NAME';
      case SettlementSortType.dueDate: return 'DEADLINE';
      case SettlementSortType.createAt: return 'LATEST';
      case SettlementSortType.amount: return 'AMOUNT';
    }
  }
}

enum ExpenseSortType {
  storeName,
  paymentDate,
  totalAmount;

  String get label {
    switch (this) {
      case ExpenseSortType.storeName:
        return '이름순';
      case ExpenseSortType.paymentDate:
        return '최신순';
      case ExpenseSortType.totalAmount:
        return '금액순';
    }
  }

  String get serverCall {
    switch (this) {
      case ExpenseSortType.storeName: return 'NAME';
      case ExpenseSortType.paymentDate: return 'LATEST';
      case ExpenseSortType.totalAmount: return 'AMOUNT';
    }
  }
}

enum FriendSortType {
  nickname,
  createdAt;

  String get label {
    switch (this) {
      case FriendSortType.nickname:
        return '이름순';
      case FriendSortType.createdAt:
        return '최신순';
    }
  }

  String get serverCall {
    switch (this) {
      case FriendSortType.nickname: return 'NAME';
      case FriendSortType.createdAt: return 'LATEST';
    }
  }
}

class AppDropdownItem<T> {
  final T value;
  final String label;
  final bool disabled;

  const AppDropdownItem({
    required this.value,
    required this.label,
    this.disabled = false,
  });
}

class AppDropdownMenu<T> extends StatelessWidget {
  final List<AppDropdownItem<T>> items;
  final T? selectedValue;
  final ValueChanged<T> onSelected;

  const AppDropdownMenu({
    super.key,
    required this.items,
    required this.selectedValue,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Container(
      width: 140,
      padding: EdgeInsets.all(AppSpacing.s4),
      decoration: BoxDecoration(
        color: colors.surfaceColors.subtler,
        borderRadius: BorderRadius.circular(AppRadius.r8),
        boxShadow: [
          BoxShadow(
            color: colors.shadowColors.neutral.withValues(alpha: 0.02),
            offset: const Offset(0, 20),
            blurRadius: 30,
            spreadRadius: 0,
          ),
        ],
        border: Border.all(
          color: colors.borderColors.neutral,
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.r8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: items.map((item) {
            final isSelected = item.value == selectedValue;
            final isDisabled = item.disabled;

            return _AppDropdownMenuItem<T>(
              item: item,
              isSelected: isSelected,
              isDisabled: isDisabled,
              onSelected: onSelected,
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _AppDropdownMenuItem<T> extends StatefulWidget {
  final AppDropdownItem<T> item;
  final bool isSelected;
  final bool isDisabled;
  final ValueChanged<T> onSelected;

  const _AppDropdownMenuItem({
    super.key,
    required this.item,
    required this.isSelected,
    required this.isDisabled,
    required this.onSelected,
  });

  @override
  State<_AppDropdownMenuItem<T>> createState() => _AppDropdownMenuItemState<T>();
}

class _AppDropdownMenuItemState<T> extends State<_AppDropdownMenuItem<T>> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    Color backgroundColor;
    if (widget.isSelected) {
      backgroundColor = colors.surfaceColors.neutralSubtler;
    } else if (_isHovered && !widget.isDisabled) {
      backgroundColor = colors.surfaceColors.neutralSubtlest;
    } else {
      backgroundColor = Colors.transparent;
    }

    Color textColor;
    if (widget.isDisabled) {
      textColor = colors.forgroundColors.neutralSubtlest;
    } else if (widget.isSelected) {
      textColor = colors.forgroundColors.neutral;
    } else {
      textColor = colors.forgroundColors.neutralSubtler;
    }

    return GestureDetector(
      onTap: widget.isDisabled ? null : () => widget.onSelected(widget.item.value),
      behavior: HitTestBehavior.opaque,
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedContainer(
          height: 46,
          duration: const Duration(milliseconds: 120),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(AppRadius.r6),
          ),
          padding: EdgeInsets.all(AppSpacing.s12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.item.label,
                  style: AppTypography.label1Medium.copyWith(color: textColor),
                ),
              ),
              if (widget.isSelected)
                Icon(
                  FluentIcons.checkmark_24_filled,
                  size: AppIconSize.icon16,
                  color: colors.forgroundColors.primary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}