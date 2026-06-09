// settlement_carousel.dart

import 'package:cash_log_app/core/theme/app_spacing.dart';
import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:cash_log_app/core/theme/colors/app_colors.dart';
import 'package:cash_log_app/core/theme/typograhy/app_typography.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_response_dto.dart';
import 'package:flutter/material.dart';
import 'settlement_card_item.dart';

class SettlementCarousel extends StatefulWidget {
  final List<SettlementResponseDto> items;

  const SettlementCarousel({
    super.key,
    required this.items,
  });

  @override
  State<SettlementCarousel> createState() => _SettlementCarouselState();
}

class _SettlementCarouselState extends State<SettlementCarousel> {
  int _currentIndex = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.91);
    _pageController.addListener(() {
      final page = _pageController.page?.round() ?? 0;
      if (page != _currentIndex) {
        setState(() => _currentIndex = page);
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorScheme>()!;

    if (widget.items.isEmpty) {
      return SizedBox(
        height: 80,
        child: Center(
          child: Text(
            '미완료 정산이 없습니다.',
            style: AppTypography.b3Regular.copyWith(
                color: colors.forgroundColors.neutralSubtlest
            ),
          ),
        ),
      );
    }

    return Column(
      children: [
        SizedBox(
          height: 137,
          child: PageView.builder(
            itemCount: widget.items.length,
            controller: _pageController,
            itemBuilder: (context, index) {
              var leftPadding = 0.0;
              var rightPadding = 0.0;
              final isFirst = index == 0;

              /// 현재 페이지 기준으로 왼쪽/오른쪽 패딩 계산
              if (index == _currentIndex - 1) {
                // 현재 카드의 바로 왼쪽 카드: 오른쪽에 s8 줘서 현재 카드와 거리 확보
                leftPadding = isFirst ? 0.0 : AppSpacing.s8;
                rightPadding = AppSpacing.s8;
              } else if (index == _currentIndex) {
                // 현재 보여지는 카드: 양쪽 패딩 없음
                leftPadding = 0.0;
                rightPadding = 0.0;
              } else {
                // 현재 카드 오른쪽 카드들: left s8로 현재 카드와 거리 확보
                leftPadding = AppSpacing.s8;
                rightPadding = 0.0;
              }

              return Padding(
                padding: EdgeInsets.only(
                  left: leftPadding,
                  right: rightPadding,
                ),
                child: SettlementCardItem(item: widget.items[index],),
              );
            },
          ),
        ),
        SizedBox(height: AppSpacing.s8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.items.length, (index) {
            final isCurrent = index == _currentIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(
                right: index != widget.items.length - 1 ? AppSpacing.s4 : 0,
              ),
              width: isCurrent ? 20 : 4,
              height: 4,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                color: isCurrent
                    ? colors.forgroundColors.primary
                    : AppColors.neutralLight40,
              ),
            );
          }),
        ),
      ],
    );
  }
}