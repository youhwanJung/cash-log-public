// notification_screen_skeleton.dart

import 'package:cash_log_app/core/common_widget/skeleton_box/skeleton_box.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class NotificationScreenSkeleton extends StatelessWidget {
  const NotificationScreenSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.only(
          top: AppSpacing.s8,
          left: AppSpacing.s20,
          right: AppSpacing.s20,
          bottom: AppSpacing.s20,
        ),
        child: Column(
          children: List.generate(6, (index) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.s12),
            child: Row(
              children: [
                SkeletonBox(width: 40, height: 40, borderRadius: 20),
                const SizedBox(width: AppSpacing.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SkeletonBox(width: double.infinity, height: 16, borderRadius: 4),
                      const SizedBox(height: AppSpacing.s6),
                      SkeletonBox(width: 100, height: 12, borderRadius: 4),
                    ],
                  ),
                ),
              ],
            ),
          )),
        ),
      ),
    );
  }
}