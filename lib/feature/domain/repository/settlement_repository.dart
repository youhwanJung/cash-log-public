import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/enum/settlement_status.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_settlement_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/update_participant_status_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/update_participants_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_list_response_dto.dart';


abstract class SettlementRepository {
  Future<ApiResult<CreateSettlementResponseDto>> createSettlements(CreateSettlementRequestDto requestDto);
  Future<ApiResult<SettlementListResponseDto>> getCreateSettlements({SettlementStatus? status, int? page, int? size, String? sortDir, String? sortName});
  Future<ApiResult<SettlementListResponseDto>> getParticipatedSettlements({SettlementStatus? status, int? page, int? size, String? sortDir, String? sortName});
  Future<ApiResult<CreateSettlementResponseDto>> getSettlementDetail(int settlementId);
  Future<ApiResult<CreateSettlementResponseDto>> updateSettlement(int settlementId, CreateSettlementRequestDto requestDto);
  Future<ApiResult<CreateSettlementResponseDto>> updateParticipantStatus(int participantId, UpdateParticipantStatusRequestDto requestDto);
  Future<ApiResult<CreateSettlementResponseDto>> updateSettlementParticipants(int settlementId, UpdateParticipantsRequestDto requestDto);
  Future<ApiResult<SettlementListResponseDto>> searchSettlements(String keyword);
  Future<ApiResult<CreateSettlementResponseDto>> settlementConfirm(int settlementId);
}