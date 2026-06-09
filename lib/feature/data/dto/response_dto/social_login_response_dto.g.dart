// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_login_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialLoginResponseDto _$SocialLoginResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SocialLoginResponseDto(
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      accessTokenExpiresIn: (json['accessTokenExpiresIn'] as num?)?.toInt(),
      refreshTokenExpiresIn: (json['refreshTokenExpiresIn'] as num?)?.toInt(),
      tokenType: json['tokenType'] as String?,
      user: json['user'] == null
          ? null
          : SocialUserResponseDto.fromJson(
              json['user'] as Map<String, dynamic>),
      isNewUser: json['isNewUser'] as bool,
    );

Map<String, dynamic> _$SocialLoginResponseDtoToJson(
        SocialLoginResponseDto instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'accessTokenExpiresIn': instance.accessTokenExpiresIn,
      'refreshTokenExpiresIn': instance.refreshTokenExpiresIn,
      'tokenType': instance.tokenType,
      'user': instance.user,
      'isNewUser': instance.isNewUser,
    };
