import 'package:cash_log_app/feature/data/dto/response_dto/settlement_item_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'settlement_option_response_dto.g.dart';

@JsonSerializable()
class SettlementOptionResponseDto {
  final int? id;
  final String? storeName;
  final String? businessNumber;
  final String? address;
  final String? description;
  final List<SettlementItemResponseDto>? settlementItems;

  SettlementOptionResponseDto({
    this.id,
    this.storeName,
    this.businessNumber,
    this.address,
    this.description,
    this.settlementItems,
  });

  factory SettlementOptionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SettlementOptionResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SettlementOptionResponseDtoToJson(this);
}
