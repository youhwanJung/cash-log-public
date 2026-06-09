import 'package:cash_log_app/feature/data/dto/request_dto/expense_item_request_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'expense_request_dto.g.dart';

@JsonSerializable()
class ExpenseRequestDto {
  final String? storeName;
  final String? businessNumber;
  final String? address;
  final int? totalAmount;
  final String? paymentDate;
  final String? category;
  final String? description;
  final List<ExpenseItemRequestDto>? items;

  ExpenseRequestDto({
    this.storeName,
    this.businessNumber,
    this.address,
    this.totalAmount,
    this.paymentDate,
    this.category,
    this.description,
    this.items,
  });

  factory ExpenseRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ExpenseRequestDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ExpenseRequestDtoToJson(this);
}
