import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_list_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/friend_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetFriendResponsesListUseCase {
  final FriendRepository _repository;

  GetFriendResponsesListUseCase(this._repository);

  Future<ApiResult<FriendListResponseDto>> execute({int? page, int? size}) async {
    return await _repository.getFriendResponsesList(page: page, size: size);
  }
}
