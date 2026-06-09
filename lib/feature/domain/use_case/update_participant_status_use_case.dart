import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/update_participant_status_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/settlement_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class UpdateParticipantStatusUseCase {
  final SettlementRepository _repository;

  UpdateParticipantStatusUseCase(this._repository);

  Future<ApiResult<CreateSettlementResponseDto>> execute(int participantId, UpdateParticipantStatusRequestDto requestDto) async {
    return await _repository.updateParticipantStatus(participantId, requestDto);
  }
}
