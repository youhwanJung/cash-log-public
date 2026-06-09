// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'disable_user_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DisableUserResponseDto _$DisableUserResponseDtoFromJson(
        Map<String, dynamic> json) =>
    DisableUserResponseDto(
      uuid: json['uuid'] as String,
      email: json['email'] as String,
      status: json['status'] as String,
      withdrawnTime: json['withdrawnTime'] as String,
    );

Map<String, dynamic> _$DisableUserResponseDtoToJson(
        DisableUserResponseDto instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'email': instance.email,
      'status': instance.status,
      'withdrawnTime': instance.withdrawnTime,
    };
