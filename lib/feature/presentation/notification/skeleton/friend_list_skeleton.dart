import 'package:cash_log_app/core/common_widget/skeleton_box/skeleton_box.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

class FriendListSkeleton extends StatelessWidget {
  final EdgeInsetsGeometry padding;

  const FriendListSkeleton({
    super.key,
    this.padding = const EdgeInsets.symmetric(horizontal: AppSpacing.s20),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Column(
        children: List.generate(10, (index) => Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.s12),
          child: Row(
            children: [
              SkeletonBox(width: 40, height: 40, borderRadius: 20),
              const SizedBox(width: AppSpacing.s12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SkeletonBox(width: 100, height: 14, borderRadius: 4),
                    const SizedBox(height: AppSpacing.s6),
                    SkeletonBox(width: 80, height: 12, borderRadius: 4),
                  ],
                ),
              ),
              SkeletonBox(width: 32, height: 32, borderRadius: 8),
            ],
          ),
        )),
      ),
    );
  }
}