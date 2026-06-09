// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_list_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationListResponseDto _$NotificationListResponseDtoFromJson(
        Map<String, dynamic> json) =>
    NotificationListResponseDto(
      data: (json['data'] as List<dynamic>)
          .map((e) =>
              NotificationItemResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num).toInt(),
      size: (json['size'] as num).toInt(),
      totalElements: (json['totalElements'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
      isFirst: json['isFirst'] as bool,
      isLast: json['isLast'] as bool,
      hasUnread: json['hasUnread'] as bool?,
    );

Map<String, dynamic> _$NotificationListResponseDtoToJson(
        NotificationListResponseDto instance) =>
    <String, dynamic>{
      'data': instance.data,
      'page': instance.page,
      'size': instance.size,
      'totalElements': instance.totalElements,
      'totalPages': instance.totalPages,
      'isFirst': instance.isFirst,
      'isLast': instance.isLast,
      'hasUnread': instance.hasUnread,
    };
