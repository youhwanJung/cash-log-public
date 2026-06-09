import 'package:cash_log_app/feature/data/dto/response_dto/participant_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_option_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'settlement_response_dto.g.dart';

@JsonSerializable()
class SettlementResponseDto {
  final int settlementId;
  final String settlementName;
  final String settlementStatus;
  final String payerUserId;
  final String payerUserName;
  final int totalAmount;
  String? paymentDate;
  final String createdDate;
  final String dueDate;
  final int paidParticipants;
  final int totalParticipants;
  final SettlementOptionResponseDto? settlementOption;
  final List<ParticipantResponseDto> participants;


  SettlementResponseDto({
    required this.settlementId,
    required this.settlementName,
    required this.payerUserId,
    required this.payerUserName,
    required this.totalAmount,
    required this.totalParticipants,
    required this.settlementStatus,
    required this.dueDate,
    this.paymentDate,
    required this.createdDate,
    required this.paidParticipants,
    required this.participants,
    required this.settlementOption,
  });

  factory SettlementResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SettlementResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SettlementResponseDtoToJson(this);
}
