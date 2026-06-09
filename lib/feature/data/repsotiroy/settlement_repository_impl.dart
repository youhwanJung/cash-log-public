import 'dart:convert';
import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/core/error/safe_api_call.dart';
import 'package:cash_log_app/core/network/api_service.dart';
import 'package:cash_log_app/core/util/logger.dart';
import 'package:cash_log_app/enum/settlement_status.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_settlement_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/update_participant_status_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/update_participants_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_list_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/settlement_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:http_parser/http_parser.dart';

@LazySingleton(as: SettlementRepository)
class SettlementRepositoryImpl implements SettlementRepository {
  final ApiService _apiService;

  SettlementRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<CreateSettlementResponseDto>> createSettlements(CreateSettlementRequestDto requestDto) async {

    final settlementJson = requestDto.settlement.toJson();

    print('📦 [createSettlement] expense JSON: ${jsonEncode(settlementJson)}');
    final settlementMultipart = MultipartFile.fromString(
      jsonEncode(requestDto.settlement.toJson()),
      contentType: MediaType('application', 'json'),
    );

    return safeApiCall(() => _apiService.createSettlement(settlementMultipart, requestDto.images));
  }

  @override
  Future<ApiResult<SettlementListResponseDto>> getCreateSettlements({SettlementStatus? status, int? page, int? size, String? sortDir, String? sortName}) async {
    return await safeApiCall(() => _apiService.getCreatedSettlements(status?.value, page, size, sortDir, sortName));
  }

  @override
  Future<ApiResult<SettlementListResponseDto>> getParticipatedSettlements({SettlementStatus? status, int? page, int? size, String? sortDir, String? sortName}) async {
    return await safeApiCall(() => _apiService.getParticipatedSettlements(status?.value, page, size, sortDir, sortName),);
  }

  @override
  Future<ApiResult<CreateSettlementResponseDto>> getSettlementDetail(int settlementId) {
    return safeApiCall(() => _apiService.getSettlementDetail(settlementId));
  }


  @override
  Future<ApiResult<CreateSettlementResponseDto>> updateSettlement(int settlementId, CreateSettlementRequestDto requestDto) async {

    final settlementJson = requestDto.settlement.toJson();
    appLog('📦 [modifySettlement] expense JSON: ${jsonEncode(settlementJson)}');
    final jsonString = jsonEncode(requestDto.settlement.toJson());
    final prettyJson = const JsonEncoder.withIndent('  ').convert(jsonDecode(jsonString));

    appLog('📦 settlementMultipart JSON:\n$prettyJson');
    final settlementMultipart = MultipartFile.fromString(
      jsonEncode(requestDto.settlement.toJson()),
      contentType: MediaType('application', 'json'),
    );

    return safeApiCall(() => _apiService.updateSettlement(settlementId, settlementMultipart, requestDto.images));
  }

  @override
  Future<ApiResult<CreateSettlementResponseDto>> updateParticipantStatus(int participantId, UpdateParticipantStatusRequestDto requestDto) {
    return safeApiCall(() => _apiService.updateParticipantStatus(participantId, requestDto));
  }

  @override
  Future<ApiResult<CreateSettlementResponseDto>> updateSettlementParticipants(int settlementId, UpdateParticipantsRequestDto requestDto) async {
    return await safeApiCall(() => _apiService.updateSettlementParticipants(settlementId, requestDto),);
  }

  @override
  Future<ApiResult<SettlementListResponseDto>> searchSettlements(String keyword) async {
    return await safeApiCall(() => _apiService.searchSettlements(keyword),);
  }

  @override
  Future<ApiResult<CreateSettlementResponseDto>> settlementConfirm(int settlementId) async {
    return await safeApiCall(() => _apiService.settlementConfirm(settlementId),);
  }
}