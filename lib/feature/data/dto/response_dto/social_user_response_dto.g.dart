// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_user_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialUserResponseDto _$SocialUserResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SocialUserResponseDto(
      provider: json['provider'] as String?,
      providerId: json['providerId'] as String?,
      email: json['email'] as String?,
      nickname: json['nickname'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
    );

Map<String, dynamic> _$SocialUserResponseDtoToJson(
        SocialUserResponseDto instance) =>
    <String, dynamic>{
      'provider': instance.provider,
      'providerId': instance.providerId,
      'email': instance.email,
      'nickname': instance.nickname,
      'phoneNumber': instance.phoneNumber,
    };
