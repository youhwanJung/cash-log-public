// main_screen_skeleton.dart

import 'package:cash_log_app/core/common_widget/divider/app_divider.dart';
import 'package:cash_log_app/core/common_widget/skeleton_box/skeleton_box.dart';
import 'package:cash_log_app/core/theme/app_radius.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

// main_screen_skeleton.dart

class MainScreenSkeleton extends StatelessWidget {
  const MainScreenSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.only(
          top: AppSpacing.s16,
          left: AppSpacing.s20,
          right: AppSpacing.s20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// ConsumptionSummarySection
            SkeletonBox(width: 160, height: 32, borderRadius: 8),
            SizedBox(height: AppSpacing.s12),
            SkeletonBox(width: double.infinity, height: 80, borderRadius: 8),
            SizedBox(height: AppSpacing.s24),

            // 미완료 정산 타이틀 + 캐러셀
            SkeletonBox(width: double.infinity, height: 170, borderRadius: AppRadius.r12),
            SizedBox(height: AppSpacing.s20),

            /// Divider
            AppDivider(
              height: 8,
              direction: DividerDirection.horizontal,
              type: DividerType.section,
            ),

            /// DateSelectionSection
            SizedBox(height: AppSpacing.s20),
            SkeletonBox(width: double.infinity, height: 80, borderRadius: 8),
            SizedBox(height: AppSpacing.s20),

            /// DailyListSection
            ...List.generate(4, (index) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s12),
              child: SkeletonBox(width: double.infinity, height: 48, borderRadius: 8),
            )),
          ],
        ),
      ),
    );
  }
}