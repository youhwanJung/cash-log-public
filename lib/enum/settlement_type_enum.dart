// lib/core/enums/settlement_type.dart
enum SettlementTypeEnum {
  created,
  participated,
}

extension SettlementTypeEnumExtension on SettlementTypeEnum {
  String get displayName {
    switch (this) {
      case SettlementTypeEnum.created:
        return '내가 만든 정산';
      case SettlementTypeEnum.participated:
        return '참여한 정산';
    }
  }

  // 서버 전송용 값
  String get value {
    switch (this) {
      case SettlementTypeEnum.created:
        return 'CREATED';
      case SettlementTypeEnum.participated:
        return 'PARTICIPATED';
    }
  }

  static SettlementTypeEnum fromString(String value) {
    return SettlementTypeEnum.values.firstWhere(
          (e) => e.value == value,
      orElse: () => SettlementTypeEnum.created,
    );
  }
}