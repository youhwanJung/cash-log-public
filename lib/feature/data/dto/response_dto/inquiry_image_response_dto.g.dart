// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inquiry_image_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InquiryImageResponseDto _$InquiryImageResponseDtoFromJson(
        Map<String, dynamic> json) =>
    InquiryImageResponseDto(
      imageId: (json['imageId'] as num?)?.toInt(),
      imageUrl: json['imageUrl'] as String?,
      createdDate: json['createdDate'] as String?,
    );

Map<String, dynamic> _$InquiryImageResponseDtoToJson(
        InquiryImageResponseDto instance) =>
    <String, dynamic>{
      'imageId': instance.imageId,
      'imageUrl': instance.imageUrl,
      'createdDate': instance.createdDate,
    };
