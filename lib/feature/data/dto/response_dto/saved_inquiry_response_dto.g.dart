// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_inquiry_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SavedInquiryResponseDto _$SavedInquiryResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SavedInquiryResponseDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      content: json['content'] as String,
      inquiryImages: (json['inquiryImages'] as List<dynamic>?)
          ?.map((e) =>
              InquiryImageResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      answer: json['answer'] as String?,
      status: json['status'] as String?,
      createdAt: json['createdAt'] as String,
      answeredAt: json['answeredAt'] as String?,
    );

Map<String, dynamic> _$SavedInquiryResponseDtoToJson(
        SavedInquiryResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'content': instance.content,
      'inquiryImages': instance.inquiryImages,
      'answer': instance.answer,
      'status': instance.status,
      'createdAt': instance.createdAt,
      'answeredAt': instance.answeredAt,
    };
