import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_calendar_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/expense_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetExpenseStatsCalendarUseCase {
  final ExpenseRepository _repository;

  GetExpenseStatsCalendarUseCase(this._repository);

  Future<ApiResult<ExpenseStatsCalendarResponseDto>> execute({String? month}) async {
    return await _repository.getExpenseStatsCalendar(month);
  }
}
