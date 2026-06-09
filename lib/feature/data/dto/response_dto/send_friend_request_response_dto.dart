import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'send_friend_request_response_dto.g.dart';

@JsonSerializable()
class SendFriendRequestResponseDto {
  final UserResponseDto sender;
  final UserResponseDto receiver;

  SendFriendRequestResponseDto({
    required this.sender,
    required this.receiver,
  });

  factory SendFriendRequestResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SendFriendRequestResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SendFriendRequestResponseDtoToJson(this);
}
