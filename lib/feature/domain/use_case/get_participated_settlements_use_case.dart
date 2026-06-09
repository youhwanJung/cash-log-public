import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/enum/settlement_status.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_list_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/settlement_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetParticipatedSettlementsUseCase {
  final SettlementRepository _repository;

  GetParticipatedSettlementsUseCase(this._repository);

  Future<ApiResult<SettlementListResponseDto>> execute({SettlementStatus? status, int? page, int? size, String? sortDir, String? sortName}) async {
    return await _repository.getParticipatedSettlements(status: status, page: page, size: size, sortDir: sortDir, sortName: sortName);
  }
}
