import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_settlement_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_list_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/settlement_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SearchSettlementsUseCase {
  final SettlementRepository _repository;

  SearchSettlementsUseCase(this._repository);

  Future<ApiResult<SettlementListResponseDto>> execute(String keyword) async {
    return await _repository.searchSettlements(keyword);
  }
}
