import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/user_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetMyInfoUseCase {
  final UserRepository _repository;

  GetMyInfoUseCase(this._repository);

  Future<ApiResult<UserResponseDto>> execute() async {
    return await _repository.getMyInfo();
  }
}
