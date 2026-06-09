import 'package:json_annotation/json_annotation.dart';

part 'expense_response_dto.g.dart';

@JsonSerializable()
class ExpenseResponseDto {
  final int expenseId;
  final int totalAmount;
  final DateTime paymentDate;
  final String category;
  final String? description;

  ExpenseResponseDto({
    required this.expenseId,
    required this.totalAmount,
    required this.paymentDate,
    required this.category,
    this.description
  });

  factory ExpenseResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ExpenseResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseResponseDtoToJson(this);
}
