import 'package:cash_log_app/feature/data/dto/request_dto/text_block_request_dto.dart';
import 'package:json_annotation/json_annotation.dart';


part 'parse_expense_request_dto.g.dart';

@JsonSerializable()
class ParseExpenseRequestDto {
  final List<TextBlockRequestDto> textBlocks;

  ParseExpenseRequestDto({
    required this.textBlocks,
  });

  factory ParseExpenseRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ParseExpenseRequestDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ParseExpenseRequestDtoToJson(this);
}
