import 'package:json_annotation/json_annotation.dart';

part 'send_friend_request_dto.g.dart';


@JsonSerializable()
class SendFriendRequestDto {
  final String toUserId;

  SendFriendRequestDto({required this.toUserId});

  factory SendFriendRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SendFriendRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SendFriendRequestDtoToJson(this);
}