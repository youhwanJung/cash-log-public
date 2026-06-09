// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_item_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettlementItemDto _$SettlementItemDtoFromJson(Map<String, dynamic> json) =>
    SettlementItemDto(
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SettlementItemDtoToJson(SettlementItemDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
    };
