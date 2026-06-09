import 'package:cash_log_app/feature/data/dto/response_dto/participant_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_image_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_item_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_option_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'create_settlement_response_dto.g.dart';

@JsonSerializable()
class CreateSettlementResponseDto {
  final int settlementId;
  final String? settlementName;
  final String? payerUserId;
  final String? payerUserName;
  final int? totalAmount;
  final int? totalParticipants;
  final String? settlementStatus;
  final String? settlementCategory;
  final DateTime? dueDate;
  final DateTime? createdDate;
  final DateTime? paymentDate;
  final SettlementOptionResponseDto? settlementOption;
  final List<ParticipantResponseDto>? participants;
  final List<SettlementImageResponseDto>? settlementImages;
  final List<SettlementItemResponseDto>? settlementItems;


  CreateSettlementResponseDto({
    required this.settlementId,
    this.settlementName,
    this.payerUserId,
    this.payerUserName,
    this.totalAmount,
    this.settlementCategory,
    this.totalParticipants,
    this.settlementStatus,
    this.dueDate,
    this.paymentDate,
    this.createdDate,
    this.settlementOption,
    this.participants,
    this.settlementImages,
    this.settlementItems,
  });

  factory CreateSettlementResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CreateSettlementResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CreateSettlementResponseDtoToJson(this);
}
