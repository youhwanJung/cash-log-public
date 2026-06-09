import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/send_friend_request_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/friend_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CancelFriendRequestUseCase {
  final FriendRepository _repository;

  CancelFriendRequestUseCase(this._repository);

  Future<ApiResult<SendFriendRequestResponseDto>> execute(int requestId) async {
    return await _repository.cancelFriendRequest(requestId);
  }
}
