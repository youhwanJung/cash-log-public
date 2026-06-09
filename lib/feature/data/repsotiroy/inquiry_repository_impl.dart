import 'dart:convert';

import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/core/error/safe_api_call.dart';
import 'package:cash_log_app/core/network/api_service.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/expenses_list_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/parse_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/saved_inquiry_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_detail_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_calendar_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_daily_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expenses_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/inquiry_item_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/parse_expense_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/saved_inquiry_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/announcement_repository.dart';
import 'package:cash_log_app/feature/domain/repository/expense_repository.dart';
import 'package:cash_log_app/feature/domain/repository/inquiry_repository.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:http_parser/http_parser.dart';

@LazySingleton(as: InquiryRepository)
class InquiryRepositoryImpl implements InquiryRepository {
  final ApiService _apiService;

  InquiryRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<SavedInquiryResponseDto>> deleteInquiry(int id) {
    return safeApiCall(() => _apiService.deleteInquiry(id));
  }

  @override
  Future<ApiResult<SavedInquiryResponseDto>> getInquiryDetail(int id) {
    return safeApiCall(() => _apiService.getInquiryDetail(id));
  }

  @override
  Future<ApiResult<List<InquiryItemResponseDto>>> getInquiryList() {
    return safeApiCall(() => _apiService.getInquiryList());
  }

  @override
  Future<ApiResult<SavedInquiryResponseDto>> editInquiry(SavedInquiryRequestDto requestDto, int id) {
    final inquiryMultipart = MultipartFile.fromString(
      jsonEncode(requestDto.inquiryRequestDto.toJson()),
      contentType: MediaType('application', 'json'),
    );

    return safeApiCall(() => _apiService.editInquiry(id, inquiryMultipart, requestDto.images));
  }

  @override
  Future<ApiResult<SavedInquiryResponseDto>> savedInquiry(SavedInquiryRequestDto requestDto) {
    final inquiryMultipart = MultipartFile.fromString(
      jsonEncode(requestDto.inquiryRequestDto.toJson()),
      contentType: MediaType('application', 'json'),
    );

    return safeApiCall(() => _apiService.savedInquiry(inquiryMultipart, requestDto.images));
  }
}