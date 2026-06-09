// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rect_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RectRequestDto _$RectRequestDtoFromJson(Map<String, dynamic> json) =>
    RectRequestDto(
      left: (json['left'] as num).toDouble(),
      top: (json['top'] as num).toDouble(),
      right: (json['right'] as num).toDouble(),
      bottom: (json['bottom'] as num).toDouble(),
    );

Map<String, dynamic> _$RectRequestDtoToJson(RectRequestDto instance) =>
    <String, dynamic>{
      'left': instance.left,
      'top': instance.top,
      'right': instance.right,
      'bottom': instance.bottom,
    };
