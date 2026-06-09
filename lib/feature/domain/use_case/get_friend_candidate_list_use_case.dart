import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_candidate_list_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/friend_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetFriendCandidateListUseCase {
  final FriendRepository _repository;

  GetFriendCandidateListUseCase(this._repository);

  Future<ApiResult<FriendCandidateListResponseDto>> execute({
    int? page,
    int? size,
    String? sortDir,
    String? sortName,
    String? nickname,
    List<String>? phoneLast4,
  }) async {
    return await _repository.getFriendCandidateList(
      page: page,
      size: size,
      sortDir: sortDir,
      sortName: sortName,
      nickname: nickname,
      phoneLast4: phoneLast4,
    );
  }
}