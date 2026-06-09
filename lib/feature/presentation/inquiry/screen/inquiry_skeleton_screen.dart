import 'package:cash_log_app/core/common_widget/skeleton_box/skeleton_box.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:flutter/material.dart';

class InquirySkeletonScreen extends StatelessWidget {
  const InquirySkeletonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.only(
          top: AppSpacing.s8,
          left: AppSpacing.s20,
          right: AppSpacing.s20,
          bottom: AppSpacing.s20,
        ),
        color: colors.backgroundColors.normal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 타이틀
            SkeletonBox(width: 80, height: 28),
            SizedBox(height: AppSpacing.s8),
            SkeletonBox(width: 200, height: 16),
            SizedBox(height: AppSpacing.s28),

            // 제목 라벨
            SkeletonBox(width: 40, height: 14),
            SizedBox(height: AppSpacing.s8),
            // 제목 인풋
            SkeletonBox(width: double.infinity, height: 48),
            SizedBox(height: AppSpacing.s20),

            // 내용 라벨
            SkeletonBox(width: 40, height: 14),
            SizedBox(height: AppSpacing.s8),
            // 내용 인풋
            SkeletonBox(width: double.infinity, height: 200),
            SizedBox(height: AppSpacing.s20),

            // 이미지 첨부 라벨
            SkeletonBox(width: 100, height: 14),
            SizedBox(height: AppSpacing.s6),
            // 이미지 업로드 박스
            SkeletonBox(width: 80, height: 80, borderRadius: 12),
            SizedBox(height: AppSpacing.s8),
            // 안내 텍스트
            SkeletonBox(width: 260, height: 12),
          ],
        ),
      ),
    );
  }
}