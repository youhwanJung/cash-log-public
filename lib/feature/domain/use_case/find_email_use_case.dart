import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/find_email_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/send_friend_request_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/friend_repository.dart';
import 'package:cash_log_app/feature/domain/repository/user_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class FindEmailUseCase {
  final UserRepository _repository;

  FindEmailUseCase(this._repository);

  Future<ApiResult<FindEmailResponseDto>> execute(String phone) async {
    return await _repository.findEmail(phone);
  }
}
