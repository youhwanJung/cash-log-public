import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/update_participants_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/settlement_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class UpdateSettlementParticipantsUseCase {
  final SettlementRepository _repository;

  UpdateSettlementParticipantsUseCase(this._repository);

  Future<ApiResult<CreateSettlementResponseDto>> execute(int settlementId, UpdateParticipantsRequestDto requestDto) async {
    return await _repository.updateSettlementParticipants(settlementId, requestDto);
  }
}
