import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/expense_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetExpenseStatsUseCase {
  final ExpenseRepository _repository;

  GetExpenseStatsUseCase(this._repository);

  Future<ApiResult<ExpenseStatsResponseDto>> execute() async {
    return await _repository.getExpenseStats();
  }
}
