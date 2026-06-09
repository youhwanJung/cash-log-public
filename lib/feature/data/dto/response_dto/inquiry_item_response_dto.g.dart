// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inquiry_item_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InquiryItemResponseDto _$InquiryItemResponseDtoFromJson(
        Map<String, dynamic> json) =>
    InquiryItemResponseDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      status: json['status'] as String,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$InquiryItemResponseDtoToJson(
        InquiryItemResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'status': instance.status,
      'createdAt': instance.createdAt,
    };
