import 'package:cash_log_app/core/common_widget/image_upload/app_image_upload.dart';
import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_image_response_dto.dart';
import 'package:flutter/material.dart';

class SettlementDetailImages extends StatelessWidget {
  final List<SettlementImageResponseDto> images;

  const SettlementDetailImages({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) return const SizedBox.shrink();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: images.map((image) {
          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.s8),
            child: AppImageUpload(
              imageUrl: image.imageUrl,
              showDeleteButton: false,
            ),
          );
        }).toList(),
      ),
    );
  }
}