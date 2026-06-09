import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_friend_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/send_friend_request_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/friend_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SendFriendRequestUseCase {
  final FriendRepository _repository;

  SendFriendRequestUseCase(this._repository);

  Future<ApiResult<SendFriendRequestResponseDto>> execute(SendFriendRequestDto requestDto) async {
    return await _repository.sendFriendRequest(requestDto);
  }
}