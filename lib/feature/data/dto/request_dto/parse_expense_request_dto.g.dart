// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parse_expense_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParseExpenseRequestDto _$ParseExpenseRequestDtoFromJson(
        Map<String, dynamic> json) =>
    ParseExpenseRequestDto(
      textBlocks: (json['textBlocks'] as List<dynamic>)
          .map((e) => TextBlockRequestDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ParseExpenseRequestDtoToJson(
        ParseExpenseRequestDto instance) =>
    <String, dynamic>{
      'textBlocks': instance.textBlocks,
    };
