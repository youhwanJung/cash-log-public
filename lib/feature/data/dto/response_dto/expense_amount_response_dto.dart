import 'package:json_annotation/json_annotation.dart';

part 'expense_amount_response_dto.g.dart';

@JsonSerializable()
class ExpenseAmountResponseDto {
  final int dayAmount;
  final int weekAmount;
  final int monthAmount;
  final int yearAmount;

  ExpenseAmountResponseDto({
    required this.dayAmount,
    required this.weekAmount,
    required this.monthAmount,
    required this.yearAmount,
  });

  factory ExpenseAmountResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ExpenseAmountResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseAmountResponseDtoToJson(this);
}
