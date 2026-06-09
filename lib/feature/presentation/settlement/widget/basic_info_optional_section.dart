// basic_info_optional_section.dart

import 'package:cash_log_app/core/common_widget/bottom_sheet/app_date_picker_bottom_sheet.dart';
import 'package:cash_log_app/core/common_widget/date/app_date_input.dart';
import 'package:cash_log_app/core/common_widget/text_input/app_text_input.dart';
import 'package:cash_log_app/core/theme/app_icon_size.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_edit_screen/settlement_edit_view_model.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BasicInfoOptionalSection extends StatelessWidget {
  final TextEditingController storeNameController;
  final TextEditingController dateController;
  final TextEditingController businessNumberController;
  final TextEditingController addressController;

  const BasicInfoOptionalSection({
    super.key,
    required this.storeNameController,
    required this.dateController,
    required this.businessNumberController,
    required this.addressController,
  });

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
      child: Selector<SettlementEditViewModel, bool>(
        selector: (_, vm) => vm.isOptionalInfoExpanded,
        builder: (context, isExpanded, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── 헤더 ──
              Padding(
                padding: const EdgeInsets.only(
                  left: AppSpacing.s16,
                  right: AppSpacing.s16,
                  top: AppSpacing.s16,
                ),
                child: GestureDetector(
                  onTap: () => context.read<SettlementEditViewModel>().toggleOptionalInfo(),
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
              // ── 펼침 내용 ──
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
                          isInCard: true,
                          label: Text('가맹점명', style: AppTypography.label2Medium.copyWith(color: colors.forgroundColors.neutralSubtle)),
                          controller: storeNameController,
                          readOnly: false, hint: '가맹점명 입력', enabled: true,
                        ),
                      ),
                      SizedBox(height: AppSpacing.s12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14),
                        child: Selector<SettlementEditViewModel, DateTime?>(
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
                                      context.read<SettlementEditViewModel>().onPaymentDateChanged(
                                        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}T00:00:00',
                                      ),
                                ).then((_) {
                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                    primaryFocus?.unfocus();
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
                          label: Text('사업자 번호', style: AppTypography.label2Medium.copyWith(color: colors.forgroundColors.neutralSubtle)),
                          controller: businessNumberController,
                          readOnly: false, hint: '사업자 번호 입력', enabled: true,
                        ),
                      ),
                      SizedBox(height: AppSpacing.s12),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.s14),
                        child: AppTextInput(
                          isInCard: true,
                          label: Text('주소', style: AppTypography.label2Medium.copyWith(color: colors.forgroundColors.neutralSubtle)),
                          controller: addressController,
                          readOnly: false, hint: '주소 입력', enabled: true,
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