// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inquiry_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InquiryRequestDto _$InquiryRequestDtoFromJson(Map<String, dynamic> json) =>
    InquiryRequestDto(
      title: json['title'] as String,
      content: json['content'] as String,
    );

Map<String, dynamic> _$InquiryRequestDtoToJson(InquiryRequestDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'content': instance.content,
    };
