// my_menu_avatar_skeleton.dart

import 'package:cash_log_app/core/common_widget/skeleton_box/skeleton_box.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class MyMenuAvatarSkeleton extends StatelessWidget {
  const MyMenuAvatarSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SkeletonBox(width: 48, height: 48, borderRadius: 24),
        const SizedBox(width: AppSpacing.s12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SkeletonBox(width: 80, height: 16, borderRadius: 4),
              const SizedBox(height: AppSpacing.s6),
              SkeletonBox(width: 120, height: 14, borderRadius: 4),
            ],
          ),
        ),
        SkeletonBox(width: 64, height: 32, borderRadius: 8),
      ],
    );
  }
}