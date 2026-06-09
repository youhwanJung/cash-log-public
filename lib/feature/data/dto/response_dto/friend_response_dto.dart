import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'friend_response_dto.g.dart';

@JsonSerializable()
class FriendResponseDto {
  final int id;
  final UserResponseDto user;
  final String status;
  final String createdAt;
  final String? imageUrl;

  FriendResponseDto({
    required this.id,
    required this.user,
    required this.status,
    required this.createdAt,
    this.imageUrl,
  });

  factory FriendResponseDto.fromJson(Map<String, dynamic> json) =>
      _$FriendResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$FriendResponseDtoToJson(this);
}
