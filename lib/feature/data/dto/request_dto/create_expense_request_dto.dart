import 'package:cash_log_app/feature/data/dto/request_dto/expense_request_dto.dart';
import 'package:dio/dio.dart';

class CreateExpenseRequestDto {
  final ExpenseRequestDto expense;
  final List<MultipartFile>? images;

  CreateExpenseRequestDto({
    required this.expense,
    this.images,
  });
}