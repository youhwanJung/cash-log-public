// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement_detail_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AnnouncementDetailResponseDto _$AnnouncementDetailResponseDtoFromJson(
        Map<String, dynamic> json) =>
    AnnouncementDetailResponseDto(
      noticeId: json['noticeId'],
      title: json['title'],
      content: json['content'],
      createdAt: json['createdAt'],
    );

Map<String, dynamic> _$AnnouncementDetailResponseDtoToJson(
        AnnouncementDetailResponseDto instance) =>
    <String, dynamic>{
      'noticeId': instance.noticeId,
      'title': instance.title,
      'content': instance.content,
      'createdAt': instance.createdAt,
    };
