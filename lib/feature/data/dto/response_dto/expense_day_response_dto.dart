import 'package:json_annotation/json_annotation.dart';

part 'expense_day_response_dto.g.dart';

@JsonSerializable()
class ExpenseDayResponseDto {
  final String date;
  final int totalAmount;


  ExpenseDayResponseDto({
    required this.date,
    required this.totalAmount,
  });

  factory ExpenseDayResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ExpenseDayResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseDayResponseDtoToJson(this);
}
