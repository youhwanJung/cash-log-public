import 'package:cash_log_app/core/theme/colors/app_color_scheme.dart';
import 'package:flutter/material.dart';

enum AppCategory {
  unclassified,
  food,
  transport,
  cafe,
  housing,
  dailySupplies,
  medical,
  education,
  leisure,
  etc;

  // 서버 통신용 영문 상수
  String get serverKey => switch (this) {
    AppCategory.unclassified => 'UNCLASSIFIED', // 미분류
    AppCategory.food => 'FOOD', // 식비
    AppCategory.transport => 'TRANSPORT', // 교통
    AppCategory.cafe => 'CAFE', // 카페
    AppCategory.housing => 'HOUSING', // 주거
    AppCategory.dailySupplies => 'DAILY_SUPPLIES', // 생활용품
    AppCategory.medical => 'MEDICAL', // 의료
    AppCategory.education => 'EDUCATION', // 교육
    AppCategory.leisure => 'LEISURE', // 여기
    AppCategory.etc => 'ETC', // 기타
  };

  String get label => switch (this) {
    AppCategory.unclassified => '미분류',
    AppCategory.food => '식비',
    AppCategory.transport => '교통',
    AppCategory.cafe => '카페',
    AppCategory.housing => '주거',
    AppCategory.dailySupplies => '생활용품',
    AppCategory.medical => '의료',
    AppCategory.education => '교육',
    AppCategory.leisure => '여가',
    AppCategory.etc => '기타',
  };

  Color color(AppColorScheme colors) => switch (this) {
    AppCategory.unclassified => colors.forgroundColors.inverseStatic,
    AppCategory.food => colors.accentColors.red,
    AppCategory.transport => colors.accentColors.blue,
    AppCategory.cafe => colors.accentColors.teal,
    AppCategory.housing => colors.accentColors.orange,
    AppCategory.dailySupplies => colors.accentColors.indigo,
    AppCategory.medical => colors.accentColors.yellow,
    AppCategory.education => colors.accentColors.violet,
    AppCategory.leisure => colors.accentColors.green,
    AppCategory.etc => colors.forgroundColors.iconPlaceholder,
  };

  static AppCategory fromServerKey(String key) {
    return AppCategory.values.firstWhere(
          (e) => e.serverKey == key,
      orElse: () => AppCategory.unclassified,
    );
  }

  bool get showDotBorder => this == AppCategory.unclassified;
}