import 'package:cash_log_app/feature/domain/model/create_settlement.dart';

enum ModifySettlementType {
  full,        // 전체 수정
  participants // 친구만 수정
}

class ModifySettlement {
  final int settlementId;
  final ModifySettlementType modifyType;
  final CreateSettlement createSettlement;

  ModifySettlement({
    required this.settlementId,
    required this.modifyType,
    required this.createSettlement,
  });
}