import 'package:json_annotation/json_annotation.dart';

part 'settlement_item_dto.g.dart';

@JsonSerializable()
class SettlementItemDto {
  final String? name;
  final int? price;
  final int? quantity;

  SettlementItemDto({
    this.name,
    this.price,
    this.quantity,
  });

  factory SettlementItemDto.fromJson(Map<String, dynamic> json) =>
      _$SettlementItemDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SettlementItemDtoToJson(this);
}