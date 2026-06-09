// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement_list_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AnnouncementListResponseDto _$AnnouncementListResponseDtoFromJson(
        Map<String, dynamic> json) =>
    AnnouncementListResponseDto(
      noticeId: (json['noticeId'] as num).toInt(),
      title: json['title'] as String,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$AnnouncementListResponseDtoToJson(
        AnnouncementListResponseDto instance) =>
    <String, dynamic>{
      'noticeId': instance.noticeId,
      'title': instance.title,
      'createdAt': instance.createdAt,
    };
