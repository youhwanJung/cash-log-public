import 'package:cash_log_app/core/common_widget/chip/app_chip.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/core/util/app_category.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/expense_input_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CategorySection extends StatefulWidget {
  const CategorySection({super.key});

  @override
  State<CategorySection> createState() => _CategorySectionState();
}

class _CategorySectionState extends State<CategorySection> {
  final _scrollController = ScrollController();

  void _scrollToSelected(AppCategory selected) {
    final index = AppCategory.values.indexOf(selected);
    const itemWidth = 80.0; // 칩 대략 너비
    final offset = index * itemWidth;
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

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
        Selector<ExpenseInputViewModel, AppCategory>(
          selector: (_, vm) => vm.selectedCategory,
          shouldRebuild: (prev, next) => prev != next,
          builder: (context, selectedCategory, _) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _scrollToSelected(selectedCategory);
            });
            return SingleChildScrollView(
              controller: _scrollController,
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
                        onPressed: () => context.read<ExpenseInputViewModel>().selectCategory(category),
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