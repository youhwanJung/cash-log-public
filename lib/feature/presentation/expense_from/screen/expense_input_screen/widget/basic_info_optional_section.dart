import 'package:cash_log_app/core/common_widget/bottom_sheet/app_date_picker_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/date/app_date_input.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/expense_input_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BasicInfoOptionalSection extends StatefulWidget {
  const BasicInfoOptionalSection({super.key});

  @override
  State<BasicInfoOptionalSection> createState() => _BasicInfoOptionalSectionState();
}

class _BasicInfoOptionalSectionState extends State<BasicInfoOptionalSection> {
  late ExpenseInputViewModel vm;
  final _storeNameController = TextEditingController();
  final _paymentDateController = TextEditingController();
  final _businessNumberController = TextEditingController();
  final _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    vm = context.read<ExpenseInputViewModel>();
    vm.addListener(_onViewModelChanged);
  }

  void _onViewModelChanged() {
    final vm = context.read<ExpenseInputViewModel>();
    if (_storeNameController.text != vm.parsedStoreName) {
      _storeNameController.text = vm.parsedStoreName;
    }
    if (_paymentDateController.text != vm.parsedPaymentDate) {
      _paymentDateController.text = _formatPaymentDate(vm.parsedPaymentDate);
    }
    if (_businessNumberController.text != vm.parsedBusinessNumber) {
      _businessNumberController.text = vm.parsedBusinessNumber;
    }
    if (_addressController.text != vm.parsedAddress) {
      _addressController.text = vm.parsedAddress;
    }
  }

  String _formatPaymentDate(String raw) {
    if (raw.isEmpty) return '';
    try {
      final dt = DateTime.parse(raw);
      return '${dt.year}.${dt.month.toString().padLeft(2, '0')}.${dt.day.toString().padLeft(2, '0')}';
    } catch (_) {
      return raw;
    }
  }

  @override
  void dispose() {
    vm.removeListener(_onViewModelChanged);
    _storeNameController.dispose();
    _paymentDateController.dispose();
    _businessNumberController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.r12),
        color: colors.surfaceColors.subtle,
        boxShadow: [
          BoxShadow(
            color: colors.shadowColors.neutral.withValues(alpha: 0.02),
            offset: const Offset(0, 20),
            blurRadius: 30,
            spreadRadius: 0,
          ),
        ],
      ),
      width: double.infinity,
      child: Selector<ExpenseInputViewModel, bool>(
        selector: (_, vm) => vm.isOptionalInfoExpanded,
        builder: (context, isExpanded, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: AppSpacing.s16,
                  right: AppSpacing.s16,
                  top: AppSpacing.s16,
                ),
                child: GestureDetector(
                  onTap: () => context.read<ExpenseInputViewModel>().toggleOptionalInfo(),
                  behavior: HitTestBehavior.opaque,
                  child: Row(
                    children: [
                      Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          color: colors.surfaceColors.primarySubtle,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            "2",
                            style: AppTypography.c3Medium.copyWith(
                              color: colors.forgroundColors.primary,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: AppSpacing.s6),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "추가 정보 ",
                              style: AppTypography.b1Medium.copyWith(
                                color: colors.forgroundColors.neutral,
                              ),
                            ),
                            TextSpan(
                              text: "(선택)",
                              style: AppTypography.b2Regular.copyWith(
                                color: colors.forgroundColors.neutralSubtlest,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      AnimatedRotation(
                        turns: isExpanded ? 0 : 0.5,
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          FluentIcons.chevron_up_24_regular,
                          size: AppIconSize.icon16,
                          color: colors.forgroundColors.neutralSubtler,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: isExpanded
                        ? [
                      SizedBox(height: AppSpacing.s12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14),
                        child: AppTextInput(
                          controller: _storeNameController,
                          onChanged: (v) => context.read<ExpenseInputViewModel>().onStoreNameChanged(v),
                          label: Text('가맹점명', style: AppTypography.label2Medium.copyWith(color: colors.forgroundColors.neutralSubtle)),
                          readOnly: false,
                          hint: '가맹점명 입력',
                          enabled: true,
                          isInCard: true,
                        ),
                      ),
                      SizedBox(height: AppSpacing.s12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14),
                        child: Selector<ExpenseInputViewModel, DateTime?>(
                          selector: (_, vm) => vm.parsedPaymentDateTime,
                          builder: (context, paymentDate, _) {
                            return AppDateInput(
                              isInCard: true,
                              label: Text('결제일자',
                                style: AppTypography.label2Medium.copyWith(
                                  color: colors.forgroundColors.neutralSubtle,
                                ),
                              ),
                              hint: '결제일자 선택',
                              value: paymentDate,
                              onTap: () {
                                AppDatePickerBottomSheet.show(
                                  context: context,
                                  title: '결제일자',
                                  buttonLabel: '확인',
                                  initialDate: paymentDate,
                                  multiSelect: false,
                                  onSingleConfirm: (date) =>
                                      context.read<ExpenseInputViewModel>().onPaymentDateChanged(date.toIso8601String()),
                                ).then((_) {
                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                    FocusScope.of(context).unfocus();
                                  });
                                });
                              },
                            );
                          },
                        ),
                      ),
                      SizedBox(height: AppSpacing.s12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14),
                        child: AppTextInput(
                          isInCard: true,
                          controller: _businessNumberController,
                          onChanged: (v) => context.read<ExpenseInputViewModel>().onBusinessNumberChanged(v),
                          label: Text('사업자 번호', style: AppTypography.label2Medium.copyWith(color: colors.forgroundColors.neutralSubtle)),
                          readOnly: false,
                          hint: '사업자 번호 입력',
                          enabled: true,
                        ),
                      ),
                      SizedBox(height: AppSpacing.s12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14),
                        child: AppTextInput(
                          isInCard: true,
                          controller: _addressController,
                          onChanged: (v) => context.read<ExpenseInputViewModel>().onAddressChanged(v),
                          label: Text('주소', style: AppTypography.label2Medium.copyWith(color: colors.forgroundColors.neutralSubtle)),
                          readOnly: false,
                          hint: '주소 입력',
                          enabled: true,
                        ),
                      ),
                    ]
                        : [],
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.s16),
            ],
          );
        },
      ),
    );
  }
}