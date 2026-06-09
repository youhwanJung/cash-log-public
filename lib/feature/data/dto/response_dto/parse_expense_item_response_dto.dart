import 'package:json_annotation/json_annotation.dart';

part 'parse_expense_item_response_dto.g.dart';

@JsonSerializable()
class ParseExpenseItemResponseDto {
  final String? name;
  final int? price;
  final int? quantity;
  final int? totalPrice;

  ParseExpenseItemResponseDto({
    this.name,
    this.price,
    this.quantity,
    this.totalPrice,
  });

  factory ParseExpenseItemResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ParseExpenseItemResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ParseExpenseItemResponseDtoToJson(this);
}
