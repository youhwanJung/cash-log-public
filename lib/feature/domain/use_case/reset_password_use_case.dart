import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/reset_password_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/find_email_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/send_friend_request_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/auth_repository.dart';
import 'package:cash_log_app/feature/domain/repository/friend_repository.dart';
import 'package:cash_log_app/feature/domain/repository/user_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ResetPasswordUseCase {
  final AuthRepository _repository;

  ResetPasswordUseCase(this._repository);

  Future<ApiResult<UserResponseDto>> execute(ResetPasswordRequestDto requestDto) async {
    return await _repository.resetPassword(requestDto);
  }
}
