import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/refresh_request_dto.dart';
import 'package:cash_log_app/feature/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class RefreshTokenUseCase {
  final AuthRepository _repository;

  RefreshTokenUseCase(this._repository);

  Future<ApiResult<void>> execute(RefreshRequestDto requestDto) async {
    return await _repository.refresh(requestDto);
  }
}
