import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_daily_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/expense_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetExpenseStatsDailyUseCase {
  final ExpenseRepository _repository;

  GetExpenseStatsDailyUseCase(this._repository);

  Future<ApiResult<List<ExpenseStatsDailyResponseDto>>> execute({String? date, String? dir, String? sort}) async {
    return await _repository.getExpenseStatsDaily(date: date, dir: dir, sort: sort);
  }
}
