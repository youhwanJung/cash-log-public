import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/core/error/safe_api_call.dart';
import 'package:cash_log_app/core/network/api_service.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_friend_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_candidate_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/send_friend_request_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/friend_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: FriendRepository)
class FriendRepositoryImpl implements FriendRepository {
  final ApiService _apiService;

  FriendRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<FriendListResponseDto>> getFriendList({int? page, int? size, String? dir, String? sort, String? keyword}) {
    return safeApiCall(() => _apiService.getFriendList(page: page, size: size, keyword: keyword, dir: dir, sort: sort));
  }

  @override
  Future<ApiResult<FriendListResponseDto>> getFriendResponsesList({int? page, int? size}) {
    return safeApiCall(() => _apiService.getFriendResponseList(page: page, size: size));
  }

  @override
  Future<ApiResult<FriendListResponseDto>> getFriendRequestList({int? page, int? size}) {
    return safeApiCall(() => _apiService.getFriendRequestList(page: page, size: size));
  }

  @override
  Future<ApiResult<FriendCandidateListResponseDto>> getFriendCandidateList({
    int? page,
    int? size,
    String? sortDir,
    String? sortName,
    String? nickname,
    List<String>? phoneLast4,
  }) {
    return safeApiCall(() => _apiService.getFriendCandidateList(
      page: page,
      size: size,
      sortDir: sortDir,
      sortName: sortName,
      nickname: nickname,
      phoneLast4: phoneLast4,
    ));
  }

  @override
  Future<ApiResult<SendFriendRequestResponseDto>> sendFriendRequest(SendFriendRequestDto requestDto) {
    return safeApiCall(() => _apiService.sendFriendRequest(requestDto));
  }

  @override
  Future<ApiResult<SendFriendRequestResponseDto>> acceptFriendRequest(int id) {
    return safeApiCall(() => _apiService.acceptFriendRequest(id));
  }

  @override
  Future<ApiResult<SendFriendRequestResponseDto>> rejectFriendRequest(int id) {
    return safeApiCall(() => _apiService.rejectFriendRequest(id));
  }

  @override
  Future<ApiResult<SendFriendRequestResponseDto>> cancelFriendRequest(int requestId) {
    return safeApiCall(() => _apiService.cancelFriendRequest(requestId));
  }

  @override
  Future<ApiResult<SendFriendRequestResponseDto>> deleteFriend(int id) {
    return safeApiCall(() => _apiService.deleteFriend(id));
  }
}