// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_list_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettlementListResponseDto _$SettlementListResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SettlementListResponseDto(
      data: (json['data'] as List<dynamic>)
          .map((e) => SettlementResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num).toInt(),
      size: (json['size'] as num).toInt(),
      totalElements: (json['totalElements'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
      isFirst: json['isFirst'] as bool,
      isLast: json['isLast'] as bool,
      hasUnread: json['hasUnread'] as bool?,
    );

Map<String, dynamic> _$SettlementListResponseDtoToJson(
        SettlementListResponseDto instance) =>
    <String, dynamic>{
      'data': instance.data,
      'page': instance.page,
      'size': instance.size,
      'totalElements': instance.totalElements,
      'totalPages': instance.totalPages,
      'isFirst': instance.isFirst,
      'isLast': instance.isLast,
      'hasUnread': instance.hasUnread,
    };
