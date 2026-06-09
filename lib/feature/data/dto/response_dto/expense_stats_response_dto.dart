import 'package:cash_log_app/feature/data/dto/response_dto/expense_amount_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'expense_stats_response_dto.g.dart';

@JsonSerializable()
class ExpenseStatsResponseDto {
  final ExpenseAmountResponseDto previous;
  final ExpenseAmountResponseDto current;
  final ExpenseAmountResponseDto diff;


  ExpenseStatsResponseDto({
    required this.previous,
    required this.current,
    required this.diff,
  });

  factory ExpenseStatsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ExpenseStatsResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseStatsResponseDtoToJson(this);
}
