// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_login_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialLoginRequestDto _$SocialLoginRequestDtoFromJson(
        Map<String, dynamic> json) =>
    SocialLoginRequestDto(
      socialProvider: json['socialProvider'] as String,
      accessToken: json['accessToken'] as String,
    );

Map<String, dynamic> _$SocialLoginRequestDtoToJson(
        SocialLoginRequestDto instance) =>
    <String, dynamic>{
      'socialProvider': instance.socialProvider,
      'accessToken': instance.accessToken,
    };
