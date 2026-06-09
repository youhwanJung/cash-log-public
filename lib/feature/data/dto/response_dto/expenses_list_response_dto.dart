import 'package:cash_log_app/feature/data/dto/response_dto/expense_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'expenses_list_response_dto.g.dart';

@JsonSerializable()
class ExpensesListResponseDto {
  final List<ExpenseResponseDto> data;
  final int page;
  final int size;
  final int totalElements;
  final int totalPages;
  final bool isFirst;
  final bool isLast;
  final bool? hasUnread;

  ExpensesListResponseDto({
    required this.data,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
    required this.isFirst,
    required this.isLast,
    required this.hasUnread,
  });

  factory ExpensesListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ExpensesListResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ExpensesListResponseDtoToJson(this);
}
