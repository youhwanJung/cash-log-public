import 'package:json_annotation/json_annotation.dart';

part 'expense_stats_daily_response_dto.g.dart';

@JsonSerializable()
class ExpenseStatsDailyResponseDto {
  final int expenseId;
  final String name;
  final String category;
  final String createdAt;
  final int amount;
  final int runningTotal;


  ExpenseStatsDailyResponseDto({
    required this.expenseId,
    required this.name,
    required this.category,
    required this.createdAt,
    required this.amount,
    required this.runningTotal,
  });

  factory ExpenseStatsDailyResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ExpenseStatsDailyResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseStatsDailyResponseDtoToJson(this);
}
