// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_option_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettlementOptionResponseDto _$SettlementOptionResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SettlementOptionResponseDto(
      id: (json['id'] as num?)?.toInt(),
      storeName: json['storeName'] as String?,
      businessNumber: json['businessNumber'] as String?,
      address: json['address'] as String?,
      description: json['description'] as String?,
      settlementItems: (json['settlementItems'] as List<dynamic>?)
          ?.map((e) =>
              SettlementItemResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SettlementOptionResponseDtoToJson(
        SettlementOptionResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'storeName': instance.storeName,
      'businessNumber': instance.businessNumber,
      'address': instance.address,
      'description': instance.description,
      'settlementItems': instance.settlementItems,
    };
