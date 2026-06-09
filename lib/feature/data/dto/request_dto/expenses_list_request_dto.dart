import 'package:json_annotation/json_annotation.dart';
import 'package:intl/intl.dart';

part 'expenses_list_request_dto.g.dart';

@JsonSerializable()
class ExpensesListRequestDto {
  @JsonKey(fromJson: _fromJson, toJson: _toJson)
  final DateTime startDate;

  @JsonKey(fromJson: _fromJson, toJson: _toJson)
  final DateTime endDate;

  final int page;
  final int size;

  ExpensesListRequestDto({
    required this.startDate,
    required this.endDate,
    required this.page,
    required this.size,
  });

  factory ExpensesListRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ExpensesListRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ExpensesListRequestDtoToJson(this);

  static String _toJson(DateTime date) =>
      DateFormat('yyyy-MM-dd').format(date);

  static DateTime _fromJson(String date) =>
      DateTime.parse(date);
}