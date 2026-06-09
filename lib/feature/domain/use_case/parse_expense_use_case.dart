import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/parse_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/parse_expense_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/expense_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ParseExpenseUseCase {
  final ExpenseRepository _repository;

  ParseExpenseUseCase(this._repository);

  Future<ApiResult<ParseExpenseResponseDto>> execute(ParseExpenseRequestDto requestDto) async {
    return await _repository.parseExpense(requestDto);
  }
}
