import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/expenses_list_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expenses_list_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/expense_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetExpensesListUseCase {
  final ExpenseRepository _repository;

  GetExpensesListUseCase(this._repository);

  Future<ApiResult<ExpensesListResponseDto>> execute(ExpensesListRequestDto requestDto) async {
    return await _repository.getExpensesList(requestDto);
  }
}
