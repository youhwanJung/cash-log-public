enum SettlementStatus {
  completed,
  pending,
}

extension SettlementStatusX on SettlementStatus {
  String get value {
    switch (this) {
      case SettlementStatus.completed:
        return 'COMPLETED';
      case SettlementStatus.pending:
        return 'PENDING';
    }
  }
}