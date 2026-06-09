import 'package:cash_log_app/feature/data/dto/response_dto/expense_day_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';
part 'expense_stats_calendar_response_dto.g.dart';

@JsonSerializable()
class ExpenseStatsCalendarResponseDto {
  final String month;
  final List<ExpenseDayResponseDto> days;
  final int monthTotalAmount;


  ExpenseStatsCalendarResponseDto({
    required this.month,
    required this.days,
    required this.monthTotalAmount,
  });

  factory ExpenseStatsCalendarResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ExpenseStatsCalendarResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseStatsCalendarResponseDtoToJson(this);
}
