import 'package:cash_log_app/feature/data/dto/request_dto/settlement_option_dto.dart';
import 'package:cash_log_app/feature/domain/model/participants.dart';
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class Settlement {
  final String? settlementName;
  final String? settlementCategory;
  final String? payerUserId;
  final int? totalAmount;
  final DateTime? paymentDate;
  final DateTime? createdDate;
  final DateTime? dueDate;
  final List<Participants>? participants;
  final SettlementOptionDto? settlementOption;

  Settlement({
    this.settlementName,
    this.settlementCategory,
    this.payerUserId,
    this.totalAmount,
    this.paymentDate,
    this.createdDate,
    this.dueDate,
    this.participants,
    this.settlementOption,
  });

  Settlement copyWith({
    String? settlementName,
    String? settlementCategory,
    String? payerUserId,
    int? totalAmount,
    DateTime? paymentDate,
    DateTime? createdDate,
    DateTime? dueDate,
    List<Participants>? participants,
    SettlementOptionDto? settlementOption,
  }) {
    return Settlement(
      settlementName: settlementName ?? this.settlementName,
      settlementCategory: settlementCategory ?? this.settlementCategory,
      payerUserId: payerUserId ?? this.payerUserId,
      totalAmount: totalAmount ?? this.totalAmount,
      paymentDate: paymentDate ?? this.paymentDate,
      createdDate: createdDate ?? this.createdDate,
      dueDate: dueDate ?? this.dueDate,
      participants: participants ?? this.participants,
      settlementOption: settlementOption ?? this.settlementOption,
    );
  }
}