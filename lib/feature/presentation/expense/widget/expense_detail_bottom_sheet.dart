import 'package:cash_log_app/core/common_widget/bottom_sheet/app_custom_flexible_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/chip/app_chip.dart';
import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/core/util/app_category.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/parse_expense_response_dto.dart';
import 'package:cash_log_app/feature/presentation/expense/expense_view_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ExpenseDetailBottomSheet {
  static void show({required BuildContext context}) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;
    final vm = context.read<ExpenseViewModel>();
    final detail = vm.expenseDetail;

    if (detail == null) return;

    AppCustomFlexibleBottomSheet.show(
      context: context,
      buttonLabel: '확인',
      listenable: vm,
      onPressed: () async {
        var result = await vm.modifyExpense();
        if(result) {
          Navigator.of(context).pop();
          DateTime selectedDate = vm.selectedDate ?? DateTime.now();
          final dateStr =
              '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}';
          vm.getExpenseStatsCalendar();
          vm.getExpenseStatsDaily(date: dateStr);
          vm.getTodayStatsDaily();
        }
      },
      isEnabled: () => vm.isDetailChanged,
      child: _ExpenseDetailContent(
        detail: detail,
        vm: vm,
        colors: colors,
      ),
    );
  }
}

class _ExpenseDetailContent extends StatefulWidget {
  const _ExpenseDetailContent({
    required this.detail,
    required this.vm,
    required this.colors,
  });

  final ParseExpenseResponseDto detail;
  final ExpenseViewModel vm;
  final AppColorScheme colors;

  @override
  State<_ExpenseDetailContent> createState() => _ExpenseDetailContentState();
}

class _ExpenseDetailContentState extends State<_ExpenseDetailContent> {
  late final TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _descriptionController = TextEditingController(
      text: widget.vm.description, // 이미 값이 있으면 초기값으로 세팅
    );
    widget.vm.addListener(_onViewModelChanged);
  }

  @override
  void dispose() {
    super.dispose();
    _descriptionController.dispose();
    widget.vm.removeListener(_onViewModelChanged);
  }

  void _onViewModelChanged() {
    if (_descriptionController.text != widget.vm.description) {
      _descriptionController.text = widget.vm.description;
    }
  }

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat('#,###');
    final category = AppCategory.fromServerKey(widget.detail.category ?? '');

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── 상점명 + 카테고리 점 ──
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: category.color(widget.colors),
                  border: category == AppCategory.unclassified
                      ? Border.all(
                    color: widget.colors.borderColors.neutralStrong,
                    width: 1,
                  )
                      : null,
                ),
              ),
              SizedBox(width: AppSpacing.s6),
              Flexible(
                child: Text(
                  widget.detail.storeName ?? '-',
                  style: AppTypography.b1Medium.copyWith(
                    color: widget.colors.forgroundColors.neutralSubtle,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.s2),

          // ── 총 금액 ──
          Text(
            widget.detail.totalAmount != null
                ? '${formatter.format(widget.detail.totalAmount)}원'
                : '-',
            style: AppTypography.display1Bold.copyWith(
              color: widget.colors.forgroundColors.neutral,
            ),
          ),
          SizedBox(height: AppSpacing.s8),

          // ── 결제 일자 + 결제 구분 (한 줄) ──
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                '결제 일자',
                style: AppTypography.b2Regular.copyWith(
                  color: widget.colors.forgroundColors.neutralSubtler,
                ),
              ),
              SizedBox(width: AppSpacing.s4),
              Flexible(
                child: Text(
                  widget.detail.paymentDate != null
                      ? DateFormat('yy.MM.dd HH:mm:ss')
                      .format(DateTime.parse(widget.detail.paymentDate!).toLocal())
                      : '-',
                  style: AppTypography.b2Regular.copyWith(
                    color: widget.colors.forgroundColors.neutral,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: AppSpacing.s8),
              AppDivider(
                type: DividerType.strong,
                direction: DividerDirection.vertical,
                height: 12,
              ),
              SizedBox(width: AppSpacing.s8),
              Text(
                '결제 구분',
                style: AppTypography.b2Regular.copyWith(
                  color: widget.colors.forgroundColors.neutralSubtler,
                ),
              ),
              SizedBox(width: AppSpacing.s4),
              Text(
                '일시불',
                style: AppTypography.b2Regular.copyWith(
                  color: widget.colors.forgroundColors.neutral,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.s16),

          // ── 메모 입력 ──
          AppTextInput(
            hint: '메모 입력',
            enabled: true,
            readOnly: false,
            controller: _descriptionController,
            onChanged: widget.vm.onDescriptionChanged,
          ),
          Container(
            height: 20,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: widget.colors.borderColors.neutral, width: 1),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.s16),

          // ── 카테고리 칩 ──
          ListenableBuilder(
            listenable: widget.vm,
            builder: (context, _) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: AppCategory.values.map((cat) {
                    return Padding(
                      padding: EdgeInsets.only(right: AppSpacing.s6),
                      child: AppChip(
                        variant: AppChipVariant.choice,
                        label: cat.label,
                        dotColor: cat.color(widget.colors),
                        showDotBorder: cat.showDotBorder,
                        type: widget.vm.selectedDetailCategory == cat
                            ? AppChipType.selected
                            : AppChipType.defaultType,
                        onPressed: () => widget.vm.selectDetailCategory(cat),
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          ),

          SizedBox(height: AppSpacing.s20),

          // ── 금액 + 부가세 ──
          _DetailRow(
            label: '금액',
            value: widget.detail.totalAmount != null
                ? '${formatter.format(widget.detail.totalAmount)}원'
                : '-',
            colors: widget.colors,
          ),
          SizedBox(height: AppSpacing.s12),
          _DetailRow(
            label: '부가세',
            value: '-',
            colors: widget.colors,
          ),
          SizedBox(height: AppSpacing.s12),
          AppDivider(height: 1, direction: DividerDirection.horizontal),
          SizedBox(height: AppSpacing.s12),

          // ── 결제 정보 ──
          _DetailRow(
            label: '결제 일자',
            value: widget.detail.paymentDate ?? '-',
            colors: widget.colors,
          ),
          SizedBox(height: AppSpacing.s12),
          _DetailRow(
            label: '결제 구분',
            value: '일시불',
            colors: widget.colors,
          ),
          SizedBox(height: AppSpacing.s12),
          _DetailRow(
            label: '결제 카드',
            value: '-',
            colors: widget.colors,
          ),
          SizedBox(height: AppSpacing.s12),
          AppDivider(height: 1, direction: DividerDirection.horizontal),
          SizedBox(height: AppSpacing.s12),

          // ── 사업자 정보 ──
          _DetailRow(
            label: '대표자명',
            value: '-',
            colors: widget.colors,
          ),
          SizedBox(height: AppSpacing.s12),
          _DetailRow(
            label: '업종',
            value: '-',
            colors: widget.colors,
          ),
          SizedBox(height: AppSpacing.s12),
          _DetailRow(
            label: '사업자 등록번호',
            value: widget.detail.businessNumber ?? '-',
            colors: widget.colors,
          ),
          SizedBox(height: AppSpacing.s12),

          // ── 주소 ──
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '주소',
                style: AppTypography.b2Regular.copyWith(
                  color: widget.colors.forgroundColors.neutralSubtler,
                ),
              ),
              SizedBox(width: AppSpacing.s12),
              Expanded(
                child: Text(
                  widget.detail.address ?? '-',
                  style: AppTypography.b2Regular.copyWith(
                    color: widget.colors.forgroundColors.neutralSubtle,
                  ),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }
}


class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    required this.colors,
  });

  final String label;
  final String value;
  final AppColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start, // 줄바꿈 대응
      children: [
        // label
        Expanded(
          flex: 0,
          child: Text(
            label,
            style: AppTypography.b2Regular.copyWith(
              color: colors.forgroundColors.neutralSubtler,
            ),
          ),
        ),

        const SizedBox(width: 12),

        // value
        Expanded(
          child: Text(
            value,
            style: AppTypography.b2Regular.copyWith(
              color: colors.forgroundColors.neutralSubtle,
            ),
            textAlign: TextAlign.end,
            softWrap: true, // 줄바꿈 허용
          ),
        ),
      ],
    );
  }
}