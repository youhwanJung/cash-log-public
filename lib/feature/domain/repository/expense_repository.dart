import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/expenses_list_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/parse_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_calendar_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_daily_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expenses_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/parse_expense_response_dto.dart';

abstract class ExpenseRepository {
  Future<ApiResult<ParseExpenseResponseDto>> createExpense(CreateExpenseRequestDto requestDto);
  Future<ApiResult<ExpenseStatsResponseDto>> getExpenseStats();
  Future<ApiResult<ParseExpenseResponseDto>> parseExpense(ParseExpenseRequestDto reqeustDto);
  Future<ApiResult<ExpenseStatsCalendarResponseDto>> getExpenseStatsCalendar(String? month);
  Future<ApiResult<List<ExpenseStatsDailyResponseDto>>> getExpenseStatsDaily({String? date, String? dir, String? sort});
  Future<ApiResult<ParseExpenseResponseDto>> getExpenseDetail(int? expenseId);
  Future<ApiResult<ExpensesListResponseDto>> getExpensesList(ExpensesListRequestDto requestDto);
  Future<ApiResult<ParseExpenseResponseDto>> modifyExpense(int expenseId, CreateExpenseRequestDto requestDto);
}