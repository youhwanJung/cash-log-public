// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_friend_request_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendFriendRequestResponseDto _$SendFriendRequestResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SendFriendRequestResponseDto(
      sender: UserResponseDto.fromJson(json['sender'] as Map<String, dynamic>),
      receiver:
          UserResponseDto.fromJson(json['receiver'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SendFriendRequestResponseDtoToJson(
        SendFriendRequestResponseDto instance) =>
    <String, dynamic>{
      'sender': instance.sender,
      'receiver': instance.receiver,
    };
