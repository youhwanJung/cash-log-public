import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/login_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/login_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<ApiResult<LoginResponseDto>> execute(LoginRequestDto requestDto) async {
    return await _repository.login(requestDto);
  }
}
