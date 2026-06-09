
enum PeriodType {
  month("월"),
  week("주"),
  day("일");

  final String label;
  const PeriodType(this.label);
}

enum ExpenseCategory {
  food,        // 식비
  transport,   // 교통
  cafe,        // 카페
  housing,     // 주거
  living,      // 생활용품
  medical,     // 의료
  education,   // 교육
  leisure,     // 여가
  etc;         // 기타

  factory ExpenseCategory.fromString(String value) {
    switch (value) {
      case 'FOOD':
        return ExpenseCategory.food;
      case 'TRANSPORT':
        return ExpenseCategory.transport;
      case 'CAFE':
        return ExpenseCategory.cafe;
      case 'HOUSING':
        return ExpenseCategory.housing;
      case 'LIVING':
        return ExpenseCategory.living;
      case 'MEDICAL':
        return ExpenseCategory.medical;
      case 'EDUCATION':
        return ExpenseCategory.education;
      case 'LEISURE':
        return ExpenseCategory.leisure;
      case 'ETC':
        return ExpenseCategory.etc;
      default:
        throw ArgumentError('Unknown ExpenseCategory: $value');
    }
  }

  String toJson() {
    switch (this) {
      case ExpenseCategory.food:
        return 'FOOD';
      case ExpenseCategory.transport:
        return 'TRANSPORT';
      case ExpenseCategory.cafe:
        return 'CAFE';
      case ExpenseCategory.housing:
        return 'HOUSING';
      case ExpenseCategory.living:
        return 'LIVING';
      case ExpenseCategory.medical:
        return 'MEDICAL';
      case ExpenseCategory.education:
        return 'EDUCATION';
      case ExpenseCategory.leisure:
        return 'LEISURE';
      case ExpenseCategory.etc:
        return 'ETC';
    }
  }

  /// 화면에 보여줄 한글 라벨
  String get label {
    switch (this) {
      case ExpenseCategory.food:
        return '식비';
      case ExpenseCategory.transport:
        return '교통';
      case ExpenseCategory.cafe:
        return '카페';
      case ExpenseCategory.housing:
        return '주거';
      case ExpenseCategory.living:
        return '생활용품';
      case ExpenseCategory.medical:
        return '의료';
      case ExpenseCategory.education:
        return '교육';
      case ExpenseCategory.leisure:
        return '여가';
      case ExpenseCategory.etc:
        return '기타';
    }
  }
}


enum SettlementStatus {
  pending,
  completed;

  factory SettlementStatus.fromString(String value) {
    switch (value) {
      case 'PENDING':
        return SettlementStatus.pending;
      case 'COMPLETED':
        return SettlementStatus.completed;
      default:
        throw ArgumentError('Unknown SettlementStatus: $value');
    }
  }

  String toJson() {
    switch (this) {
      case SettlementStatus.pending:
        return 'PENDING';
      case SettlementStatus.completed:
        return 'COMPLETED';
    }
  }
}

enum PaymentStatus {
  unpaid,   // 미결제
  paid;     // 결제 완료

  factory PaymentStatus.fromString(String value) {
    switch (value) {
      case 'UNPAID':
        return PaymentStatus.unpaid;
      case 'PAID':
        return PaymentStatus.paid;
      default:
        throw ArgumentError('Unknown PaymentStatus: $value');
    }
  }

  String toJson() {
    switch (this) {
      case PaymentStatus.unpaid:
        return 'UNPAID';
      case PaymentStatus.paid:
        return 'PAID';
    }
  }
}
