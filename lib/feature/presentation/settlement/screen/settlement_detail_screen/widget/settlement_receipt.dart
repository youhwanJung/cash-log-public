import 'package:cash_log_app/core/common_widget/button/app_ghost_button.dart';
import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';

class SettlementDetailReceipt extends StatelessWidget {
  final CreateSettlementResponseDto settlement;
  final bool isExpanded;
  final VoidCallback onToggleExpanded;

  const SettlementDetailReceipt({
    super.key,
    required this.settlement,
    required this.isExpanded,
    required this.onToggleExpanded,
  });

  String get _formattedAmount {
    final amount = (settlement.totalAmount ?? 0).toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]},',
    );
    return '$amount원';
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    return '${date.year}.${date.month.toString().padLeft(2, '0')}.${date.day.toString().padLeft(2, '0')}';
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]},',
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final items = settlement.settlementOption?.settlementItems ?? [];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(
        left: AppSpacing.s16,
        right: AppSpacing.s16,
        top: AppSpacing.s12,
        bottom: AppSpacing.s12,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceColors.neutralSubtler,
        borderRadius: BorderRadius.circular(AppRadius.r8),
      ),
      child: Column(
        children: [
          SizedBox(height: AppSpacing.s4),
          _InfoRow(label: '가맹점명', value: settlement.settlementOption?.storeName ?? '-'),
          SizedBox(height: AppSpacing.s12),
          _InfoRow(label: '결제 금액', value: _formattedAmount),
          SizedBox(height: AppSpacing.s12),
          _InfoRow(label: '마감 일자', value: _formatDate(settlement.dueDate)),
          SizedBox(height: AppSpacing.s12),
          _InfoRow(label: '결제 일자', value: _formatDate(settlement.paymentDate)),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            child: Column(
              children: isExpanded && items.isNotEmpty
                  ? [
                SizedBox(height: AppSpacing.s12),
                AppDivider(direction: DividerDirection.horizontal, height: 1),
                SizedBox(height: AppSpacing.s12),
                ...items.asMap().entries.expand((entry) {
                  final i = entry.key;
                  final item = entry.value;
                  final itemTotal = (item.price ?? 0) * (item.quantity ?? 0);
                  return [
                    _InfoRow(
                      label: '${item.name ?? '-'} ${item.quantity ?? 0}개',
                      value: '${_formatNumber(itemTotal)}원',
                    ),
                    if (i != items.length - 1) SizedBox(height: AppSpacing.s12),
                  ];
                }),
              ]
                  : [],
            ),
          ),
          SizedBox(height: AppSpacing.s4),
          AppGhostButton(
            label: isExpanded ? '접기' : '더보기',
            type: AppGhostButtonType.secondary,
            size: AppGhostButtonSize.sm,
            isFullWidth: false,
            isLoading: false,
            suffixIcon: isExpanded
                ? FluentIcons.chevron_up_24_regular
                : FluentIcons.chevron_down_24_regular,
            onPressed: onToggleExpanded,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatefulWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  State<_InfoRow> createState() => _InfoRowState();
}

class _InfoRowState extends State<_InfoRow> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          widget.label,
          style: AppTypography.b2Regular.copyWith(
            color: colors.forgroundColors.neutralSubtler,
          ),
        ),
        const SizedBox(width: AppSpacing.s12),
        Expanded(
          child: SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              widget.value,
              style: AppTypography.b2Regular.copyWith(
                color: colors.forgroundColors.neutralSubtle,
              ),
              maxLines: 1,
            ),
          ),
        ),
      ],
    );
  }
}