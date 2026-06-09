import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/disable_user_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/expenses_list_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/disable_user_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expenses_list_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/auth_repository.dart';
import 'package:cash_log_app/feature/domain/repository/expense_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class DisableUserUseCase {
  final AuthRepository _repository;

  DisableUserUseCase(this._repository);

  Future<ApiResult<DisableUserResponseDto>> execute(DisableUserRequestDto requestDto) async {
    return await _repository.disableUser(requestDto);
  }
}
