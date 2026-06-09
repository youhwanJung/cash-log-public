import 'package:cash_log_app/feature/data/dto/request_dto/settlement_item_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'settlement_option_dto.g.dart';

@JsonSerializable()
class SettlementOptionDto {
  final String? storeName;
  final String? address;
  final String? description;
  final String? businessNumber;
  final List<SettlementItemDto>? items;


  SettlementOptionDto({
    this.storeName,
    this.address,
    this.description,
    this.businessNumber,
    this.items,
  });

  factory SettlementOptionDto.fromJson(Map<String, dynamic> json) =>
      _$SettlementOptionDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SettlementOptionDtoToJson(this);
}