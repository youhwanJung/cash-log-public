// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friend_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FriendResponseDto _$FriendResponseDtoFromJson(Map<String, dynamic> json) =>
    FriendResponseDto(
      id: (json['id'] as num).toInt(),
      user: UserResponseDto.fromJson(json['user'] as Map<String, dynamic>),
      status: json['status'] as String,
      createdAt: json['createdAt'] as String,
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$FriendResponseDtoToJson(FriendResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'imageUrl': instance.imageUrl,
    };
