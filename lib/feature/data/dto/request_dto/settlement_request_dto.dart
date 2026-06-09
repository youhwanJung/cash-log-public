import 'package:cash_log_app/feature/data/dto/request_dto/participant_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/settlement_option_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'settlement_request_dto.g.dart';

@JsonSerializable()
class SettlementRequestDto {
  final String? settlementName;
  final String? settlementCategory;
  final String? payerUserId;
  final int? totalAmount;
  final DateTime? paymentDate;
  final DateTime? createdDate;
  final DateTime? dueDate;
  final List<ParticipantRequestDto>? participants;
  final SettlementOptionDto? settlementOption;


  SettlementRequestDto({
    this.settlementName,
    this.settlementCategory,
    this.payerUserId,
    this.totalAmount,
    this.createdDate,
    this.dueDate,
    this.paymentDate,
    this.participants,
    this.settlementOption,
  });

  factory SettlementRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SettlementRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SettlementRequestDtoToJson(this);
}