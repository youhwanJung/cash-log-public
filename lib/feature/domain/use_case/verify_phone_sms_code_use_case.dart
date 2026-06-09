import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/expenses_list_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_phone_sms_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/verify_phone_sms_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expenses_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/send_phone_sms_code_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/auth_repository.dart';
import 'package:cash_log_app/feature/domain/repository/expense_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class VerifyPhoneSmsCodeUseCase {
  final AuthRepository _repository;

  VerifyPhoneSmsCodeUseCase(this._repository);

  Future<ApiResult<SendPhoneSmsCodeResponseDto>> execute(VerifyPhoneSmsCodeRequestDto requestDto) async {
    return await _repository.verifyPhoneSmsCode(requestDto);
  }
}
