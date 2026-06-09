// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_image_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseImageResponseDto _$ExpenseImageResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ExpenseImageResponseDto(
      imageId: (json['imageId'] as num?)?.toInt(),
      imageUrl: json['imageUrl'] as String?,
      createdDate: json['createdDate'] as String?,
    );

Map<String, dynamic> _$ExpenseImageResponseDtoToJson(
        ExpenseImageResponseDto instance) =>
    <String, dynamic>{
      'imageId': instance.imageId,
      'imageUrl': instance.imageUrl,
      'createdDate': instance.createdDate,
    };
