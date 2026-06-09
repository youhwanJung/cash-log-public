import 'package:cash_log_app/core/common_widget/chip/app_chip.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/core/util/app_category.dart';
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_edit_screen/settlement_edit_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
          child: Text(
            "카테고리",
            style: AppTypography.label2Medium.copyWith(
              color: colors.forgroundColors.neutralSubtle,
            ),
          ),
        ),
        SizedBox(height: AppSpacing.s6),
        Selector<SettlementEditViewModel, AppCategory>(
          selector: (_, vm) => vm.selectedCategory,
          builder: (context, selectedCategory, _) {
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.s16),
                child: Row(
                  children: AppCategory.values.map((category) {
                    return Padding(
                      padding: EdgeInsets.only(right: AppSpacing.s8),
                      child: AppChip(
                        variant: AppChipVariant.choice,
                        label: category.label,
                        dotColor: category.color(colors),
                        showDotBorder: category.showDotBorder,
                        type: selectedCategory == category
                            ? AppChipType.selected
                            : AppChipType.defaultType,
                        onPressed: () => context.read<SettlementEditViewModel>().selectCategory(category),
                      ),
                    );
                  }).toList(),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}