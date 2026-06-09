// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_read_all_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationReadAllResponseDto _$NotificationReadAllResponseDtoFromJson(
        Map<String, dynamic> json) =>
    NotificationReadAllResponseDto(
      nickname: json['nickname'] as String,
      updatedCount: (json['updatedCount'] as num).toInt(),
    );

Map<String, dynamic> _$NotificationReadAllResponseDtoToJson(
        NotificationReadAllResponseDto instance) =>
    <String, dynamic>{
      'nickname': instance.nickname,
      'updatedCount': instance.updatedCount,
    };
