import 'package:json_annotation/json_annotation.dart';

part 'send_friends_request_dto.g.dart';

@JsonSerializable()
class SendFriendsRequestDto {
  final String toUserId;
  SendFriendsRequestDto({
    required this.toUserId
  });

  factory SendFriendsRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SendFriendsRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SendFriendsRequestDtoToJson(this);
}