import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_social_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/sign_up_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/auth_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SignUpSocialUseCase {
  final AuthRepository _repository;

  SignUpSocialUseCase(this._repository);

  Future<ApiResult<SignUpResponseDto>> execute(SignUpSocialRequestDto requestDto) async {
    return await _repository.signupSocial(requestDto);
  }
}
