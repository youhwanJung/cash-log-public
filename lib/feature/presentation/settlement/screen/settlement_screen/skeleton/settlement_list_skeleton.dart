import 'package:cash_log_app/core/common_widget/skeleton_box/skeleton_box.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class SettlementListSkeleton extends StatelessWidget {
  const SettlementListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.only(
        left: AppSpacing.s20,
        right: AppSpacing.s20,
        bottom: AppSpacing.s20,
      ),
      itemCount: 6,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.s8),
      itemBuilder: (_, __) => SkeletonBox(
        width: double.infinity,
        height: 80,
        borderRadius: 12,
      ),
    );
  }
}