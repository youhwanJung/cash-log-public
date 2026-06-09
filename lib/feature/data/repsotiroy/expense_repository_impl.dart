import 'dart:convert';

import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/core/error/safe_api_call.dart';
import 'package:cash_log_app/core/network/api_service.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/expenses_list_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/parse_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_calendar_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_daily_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expenses_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/parse_expense_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/expense_repository.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:http_parser/http_parser.dart';

@LazySingleton(as: ExpenseRepository)
class ExpenseRepositoryImpl implements ExpenseRepository {
  final ApiService _apiService;

  ExpenseRepositoryImpl(this._apiService);

  /// 소비 생성하기
  @override
  Future<ApiResult<ParseExpenseResponseDto>> createExpense(CreateExpenseRequestDto requestDto) {

    final expenseJson = requestDto.expense.toJson();

    print('📦 [createExpense] expense JSON: ${jsonEncode(expenseJson)}');

    // for (int i = 0; i < requestDto?.images.length; i++) {
    //   final img = requestDto.images[i];
    //   print('🖼️ [createExpense] image[$i]: filename=${img.filename}, length=${img.length}');
    // }

    final expenseMultipart = MultipartFile.fromString(
      jsonEncode(requestDto.expense.toJson()),
      contentType: MediaType('application', 'json'),
    );

    return safeApiCall(() => _apiService.createExpense(expenseMultipart, requestDto.images));
  }

  /// 내 소비현황 확인하기
  @override
  Future<ApiResult<ExpenseStatsResponseDto>> getExpenseStats() {
    return safeApiCall(() => _apiService.getExpenseStats());
  }

  /// ocr 데이터 전처리 작업.
  @override
  Future<ApiResult<ParseExpenseResponseDto>> parseExpense(ParseExpenseRequestDto requestDto) {
    return safeApiCall(() => _apiService.parseExpense(requestDto));
  }

  /// 일별 소비현황 가져오기.
  @override
  Future<ApiResult<List<ExpenseStatsDailyResponseDto>>> getExpenseStatsDaily({String? date, String? dir, String? sort}) {
    return safeApiCall(() => _apiService.getExpenseStatsDaily(date, dir, sort));
  }

  /// 월별 소비현황 확인하기.
  @override
  Future<ApiResult<ExpenseStatsCalendarResponseDto>> getExpenseStatsCalendar(String? month) {
    return safeApiCall(() => _apiService.getExpenseStatsCalendar(month));
  }

  /// 날짜로 소비 내역 가져오기.
  @override
  Future<ApiResult<ExpensesListResponseDto>> getExpensesList(
      ExpensesListRequestDto requestDto) {
    try {
      return safeApiCall(() => _apiService.getExpenses(
        startDate: DateFormat('yyyy-MM-dd').format(requestDto.startDate),
        endDate: DateFormat('yyyy-MM-dd').format(requestDto.endDate),
        page: requestDto.page,
        size: requestDto.size,
      ));
    } catch (e) {
      print(e);
      rethrow;
    }
  }

  /// 소비 상세 정보 가져오기
  @override
  Future<ApiResult<ParseExpenseResponseDto>> getExpenseDetail(int? expenseId) {
    return safeApiCall(() => _apiService.getExpenseDetail(expenseId));
  }

  /// 소비 내용 수정하기.
  @override
  Future<ApiResult<ParseExpenseResponseDto>> modifyExpense(int expenseId, CreateExpenseRequestDto requestDto) {
    final expenseMultipart = MultipartFile.fromString(
      jsonEncode(requestDto.expense.toJson()),
      contentType: MediaType('application', 'json'),
    );

    return safeApiCall(() => _apiService.modifyExpense(expenseId, expenseMultipart));
  }
}