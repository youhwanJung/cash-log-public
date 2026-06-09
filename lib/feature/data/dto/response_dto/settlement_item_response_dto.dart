import 'package:json_annotation/json_annotation.dart';

part 'settlement_item_response_dto.g.dart';

@JsonSerializable()
class SettlementItemResponseDto {
  final String? name;
  final int? price;
  final int? quantity;
  final int? totalPrice;

  SettlementItemResponseDto({
    this.name,
    this.price,
    this.quantity,
    this.totalPrice,
  });

  factory SettlementItemResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SettlementItemResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SettlementItemResponseDtoToJson(this);
}
