import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_friend_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_candidate_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/send_friend_request_response_dto.dart';

abstract class FriendRepository {
  Future<ApiResult<FriendListResponseDto>> getFriendList({int? page, int? size, String? dir, String? sort, String? keyword});
  Future<ApiResult<FriendListResponseDto>> getFriendResponsesList({int? page, int? size});
  Future<ApiResult<FriendListResponseDto>> getFriendRequestList({int? page, int? size});
  Future<ApiResult<FriendCandidateListResponseDto>> getFriendCandidateList({int? page, int? size, String? sortDir, String? sortName, String? nickname, List<String>? phoneLast4,});
  Future<ApiResult<SendFriendRequestResponseDto>> sendFriendRequest(SendFriendRequestDto requestDto);
  Future<ApiResult<SendFriendRequestResponseDto>> acceptFriendRequest(int id);
  Future<ApiResult<SendFriendRequestResponseDto>> rejectFriendRequest(int id);
  Future<ApiResult<SendFriendRequestResponseDto>> deleteFriend(int id);
  Future<ApiResult<SendFriendRequestResponseDto>> cancelFriendRequest(int requestId);
}