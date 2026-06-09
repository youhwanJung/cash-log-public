// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'text_block_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TextBlockRequestDto _$TextBlockRequestDtoFromJson(Map<String, dynamic> json) =>
    TextBlockRequestDto(
      text: json['text'] as String,
      rect: RectRequestDto.fromJson(json['rect'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TextBlockRequestDtoToJson(
        TextBlockRequestDto instance) =>
    <String, dynamic>{
      'text': instance.text,
      'rect': instance.rect,
    };
