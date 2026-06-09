import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'friend_candidate_list_response_dto.g.dart';

@JsonSerializable()
class FriendCandidateListResponseDto {
  final List<UserResponseDto> data;
  final int page;
  final int size;
  final int totalElements;
  final int totalPages;
  final bool isFirst;
  final bool isLast;
  final bool? hasUnread;

  FriendCandidateListResponseDto({
    required this.data,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
    required this.isFirst,
    required this.isLast,
    required this.hasUnread,
  });

  factory FriendCandidateListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$FriendCandidateListResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$FriendCandidateListResponseDtoToJson(this);
}
