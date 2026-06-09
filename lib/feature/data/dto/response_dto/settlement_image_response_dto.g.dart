// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_image_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettlementImageResponseDto _$SettlementImageResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SettlementImageResponseDto(
      imageId: (json['imageId'] as num).toInt(),
      imageUrl: json['imageUrl'] as String,
      createdDate: json['createdDate'] as String,
    );

Map<String, dynamic> _$SettlementImageResponseDtoToJson(
        SettlementImageResponseDto instance) =>
    <String, dynamic>{
      'imageId': instance.imageId,
      'imageUrl': instance.imageUrl,
      'createdDate': instance.createdDate,
    };
