import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/parse_expense_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/expense_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ModifyExpenseuseCase {
  final ExpenseRepository _repository;

  ModifyExpenseuseCase(this._repository);

  Future<ApiResult<ParseExpenseResponseDto>> execute(int expenseId, CreateExpenseRequestDto requestDto) async {
    return await _repository.modifyExpense(expenseId, requestDto);
  }
}
