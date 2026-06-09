import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_settlement_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/settlement_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CreateSettlementUseCase {
  final SettlementRepository _repository;

  CreateSettlementUseCase(this._repository);

  Future<ApiResult<CreateSettlementResponseDto>> execute(CreateSettlementRequestDto requestDto) async {
    return await _repository.createSettlements(requestDto);
  }
}
