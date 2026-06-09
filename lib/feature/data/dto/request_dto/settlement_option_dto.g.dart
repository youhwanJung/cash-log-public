// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_option_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettlementOptionDto _$SettlementOptionDtoFromJson(Map<String, dynamic> json) =>
    SettlementOptionDto(
      storeName: json['storeName'] as String?,
      address: json['address'] as String?,
      description: json['description'] as String?,
      businessNumber: json['businessNumber'] as String?,
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => SettlementItemDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SettlementOptionDtoToJson(
        SettlementOptionDto instance) =>
    <String, dynamic>{
      'storeName': instance.storeName,
      'address': instance.address,
      'description': instance.description,
      'businessNumber': instance.businessNumber,
      'items': instance.items,
    };
