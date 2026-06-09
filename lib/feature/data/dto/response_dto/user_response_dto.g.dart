// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserResponseDto _$UserResponseDtoFromJson(Map<String, dynamic> json) =>
    UserResponseDto(
      uuid: json['uuid'] as String,
      nickname: json['nickname'] as String,
      phoneMasked: json['phoneMasked'] as String,
      phone: json['phone'] as String,
      role: json['role'] as String,
      status: json['status'] as String,
      profileImage: json['profileImage'] as String?,
      isOnline: json['isOnline'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      requestId: (json['requestId'] as num?)?.toInt(),
      isRequested: json['isRequested'] as bool?,
      email: json['email'] as String?,
    );

Map<String, dynamic> _$UserResponseDtoToJson(UserResponseDto instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'nickname': instance.nickname,
      'phoneMasked': instance.phoneMasked,
      'phone': instance.phone,
      'role': instance.role,
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
      'profileImage': instance.profileImage,
      'isOnline': instance.isOnline,
      'requestId': instance.requestId,
      'isRequested': instance.isRequested,
      'email': instance.email,
    };
