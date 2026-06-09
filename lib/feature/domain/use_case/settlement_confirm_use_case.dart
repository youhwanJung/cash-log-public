import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/update_participant_status_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/settlement_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SettlementConfirmUseCase {
  final SettlementRepository _repository;

  SettlementConfirmUseCase(this._repository);

  Future<ApiResult<CreateSettlementResponseDto>> execute(int settlementId) async {
    return await _repository.settlementConfirm(settlementId);
  }
}
