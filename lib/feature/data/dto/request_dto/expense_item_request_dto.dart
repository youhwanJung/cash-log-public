import 'package:json_annotation/json_annotation.dart';

part 'expense_item_request_dto.g.dart';

@JsonSerializable()
class ExpenseItemRequestDto {
  final String? name;
  final int? price;
  final int? quantity;
  final int? itemTotal;

  ExpenseItemRequestDto({
    this.name,
    this.price,
    this.quantity,
    this.itemTotal,
  });

  factory ExpenseItemRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ExpenseItemRequestDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ExpenseItemRequestDtoToJson(this);
}
