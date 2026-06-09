import 'package:cash_log_app/feature/data/dto/response_dto/expense_image_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/parse_expense_item_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'parse_expense_response_dto.g.dart';

@JsonSerializable()
class ParseExpenseResponseDto {
  final String? storeName;
  final String? businessNumber;
  final String? address;
  final int? totalAmount;
  final String? paymentDate;
  final String? category;
  final String? description;
  final List<ParseExpenseItemResponseDto> items;
  final List<ExpenseImageResponseDto>? expenseImages;

  ParseExpenseResponseDto({
    this.storeName,
    this.businessNumber,
    this.address,
    this.totalAmount,
    this.paymentDate,
    this.category,
    this.description,
    required this.items,
    this.expenseImages,
  });

  factory ParseExpenseResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ParseExpenseResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ParseExpenseResponseDtoToJson(this);
}
