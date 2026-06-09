import 'dart:convert';

import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/core/error/safe_api_call.dart';
import 'package:cash_log_app/core/network/api_service.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/expenses_list_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/parse_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_detail_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_calendar_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_daily_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expenses_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/parse_expense_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/announcement_repository.dart';
import 'package:cash_log_app/feature/domain/repository/expense_repository.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:http_parser/http_parser.dart';

@LazySingleton(as: AnnouncementRepository)
class AnnouncementRepositoryImpl implements AnnouncementRepository {
  final ApiService _apiService;

  AnnouncementRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<List<AnnouncementListResponseDto>>> getAnnouncementList() {
    return safeApiCall(() => _apiService.getAnnouncementList());
  }

  @override
  Future<ApiResult<AnnouncementDetailResponseDto>> getAnnouncementDetail(int noticeId) {
    return safeApiCall(() => _apiService.getAnnouncementDetail(noticeId));
  }
}