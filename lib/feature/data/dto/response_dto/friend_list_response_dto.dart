import 'package:cash_log_app/feature/data/dto/response_dto/friend_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'friend_list_response_dto.g.dart';

@JsonSerializable()
class FriendListResponseDto {
  final List<FriendResponseDto> data;
  final int page;
  final int size;
  final int totalElements;
  final int totalPages;
  final bool isFirst;
  final bool isLast;
  final bool? hasUnread;

  FriendListResponseDto({
    required this.data,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
    required this.isFirst,
    required this.isLast,
    this.hasUnread,
  });

  FriendListResponseDto copyWith({
    List<FriendResponseDto>? data,
    int? page,
    int? size,
    int? totalElements,
    int? totalPages,
    bool? isFirst,
    bool? isLast,
    bool? hasUnread,
  }) {
    return FriendListResponseDto(
      data: data ?? this.data,
      page: page ?? this.page,
      size: size ?? this.size,
      totalElements: totalElements ?? this.totalElements,
      totalPages: totalPages ?? this.totalPages,
      isFirst: isFirst ?? this.isFirst,
      isLast: isLast ?? this.isLast,
      hasUnread: hasUnread ?? this.hasUnread,
    );
  }

  factory FriendListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$FriendListResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$FriendListResponseDtoToJson(this);
}
