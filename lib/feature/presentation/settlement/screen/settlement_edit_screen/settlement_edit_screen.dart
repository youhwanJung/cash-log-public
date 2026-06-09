import 'package:cash_log_app/core/common_widget/app_bar/app_bar.dart';
import 'package:cash_log_app/core/common_widget/button/app_button.dart';
import 'package:cash_log_app/core/common_widget/icon/app_ghost_icon.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_edit_screen/settlement_edit_view_model.dart';
import 'package:cash_log_app/feature/presentation/settlement/widget/basic_info_optional_section.dart';
import 'package:cash_log_app/feature/presentation/settlement/widget/basic_info_section.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart' hide TextInputType;
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SettlementEditScreen extends StatefulWidget {
  const SettlementEditScreen({super.key});

  @override
  State<SettlementEditScreen> createState() => _SettlementEditScreenState();
}

class _SettlementEditScreenState extends State<SettlementEditScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _amountController;
  late final TextEditingController _storeNameController;
  late final TextEditingController _dateController;
  late final TextEditingController _businessNumberController;
  late final TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    final vm = context.read<SettlementEditViewModel>();
    _titleController = TextEditingController(text: vm.initialTitle);
    _amountController = TextEditingController(text: vm.initialAmount);
    _storeNameController = TextEditingController(text: vm.initialStoreName);
    _dateController = TextEditingController(
      text: vm.initialDate.split('T').first,
    );
    _businessNumberController = TextEditingController(text: vm.initialBusinessNumber);
    _addressController = TextEditingController(text: vm.initialAddress);
  }

  @override
  void dispose() {
    super.dispose();
    _titleController.dispose();
    _amountController.dispose();
    _storeNameController.dispose();
    _dateController.dispose();
    _businessNumberController.dispose();
    _addressController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettlementEditViewModel>();
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Scaffold(
      backgroundColor: colors.backgroundColors.neutral,
      appBar: CommonAppBar(
        backgroundColor: colors.backgroundColors.neutral,
        type: AppBarType.subIcon,
        centerWidget: Text(
          "정보 수정",
          style: AppTypography.h4Medium
              .copyWith(color: colors.forgroundColors.neutral),
        ),
        leadingWidget: AppGhostIcon(
          onPressed: () {
            context.pop();
          },
          type: AppGhostIconType.secondary,
          size: AppGhostIconSize.lg,
          isLoading: false,
          icon: FluentIcons.chevron_left_24_regular,
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.opaque,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: AppSpacing.s20,
                  right: AppSpacing.s20,
                  top: AppSpacing.s16,
                  bottom: AppSpacing.s20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BasicInfoSection(
                      titleController: _titleController,
                      amountController: _amountController,
                      onParseComplete: () {
                        final vm = context.read<SettlementEditViewModel>();
                        if (vm.parsedAmount != null) _amountController.text = vm.parsedAmount!;
                        if (vm.parsedStoreName != null) _storeNameController.text = vm.parsedStoreName!;
                        if (vm.parsedPaymentDate != null) _dateController.text = vm.parsedPaymentDate!.split('T').first!;
                        if (vm.parsedBusinessNumber != null) _businessNumberController.text = vm.parsedBusinessNumber!;
                        if (vm.parsedAddress != null) _addressController.text = vm.parsedAddress!;
                      },
                      onChanged: () => setState(() {}),
                    ),
                    SizedBox(height: AppSpacing.s8,),
                    BasicInfoOptionalSection(
                      storeNameController: _storeNameController,
                      dateController: _dateController,
                      businessNumberController: _businessNumberController,
                      addressController: _addressController,
                    ),
                  ],
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                  top: AppSpacing.s12,
                  left: AppSpacing.s20,
                  right: AppSpacing.s20,
                  bottom: AppSpacing.s12,
                ),
                child: AppButton(
                  onPressed: vm.canSave(
                    title: _titleController.text,
                    amount: _amountController.text,
                  ) ? () async {
                    final vm = context.read<SettlementEditViewModel>();
                    if (!vm.hasSettledMembers) {
                      final success = await vm.createModifySettlement(
                        title: _titleController.text,
                        amount: _amountController.text,
                        storeName: _storeNameController.text,
                        date: _dateController.text,
                        businessNumber: _businessNumberController.text,
                        address: _addressController.text,
                      );
                      if (success && vm.initModifySettlement != null && context.mounted) {
                        context.push(
                          AppRoutePath.SETTLEMENT_MODIFY_CONFIRM,
                          extra: vm.initModifySettlement,
                        );
                      }
                    } else {
                      final success = await vm.updateSettlement(
                        title: _titleController.text,
                        amount: _amountController.text,
                        storeName: _storeNameController.text,
                        date: _dateController.text,
                        businessNumber: _businessNumberController.text,
                        address: _addressController.text,
                      );
                      if (success && context.mounted) {
                        context.pop();
                      }
                    }
                  } : null,
                  type: AppButtonType.primary,
                  size: ButtonSize.xl,
                  isFullWidth: true,
                  label: '저장',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
