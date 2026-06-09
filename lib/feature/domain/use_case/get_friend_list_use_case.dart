import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_list_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/friend_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetFriendListUseCase {
  final FriendRepository _repository;

  GetFriendListUseCase(this._repository);

  Future<ApiResult<FriendListResponseDto>> execute({int? page, int? size, String? dir, String? sort,  String? keyword}) async {
    return await _repository.getFriendList(page: page, size: size, dir: dir, sort: sort, keyword: keyword);
  }
}
