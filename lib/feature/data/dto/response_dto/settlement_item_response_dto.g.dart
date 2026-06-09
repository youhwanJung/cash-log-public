// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_item_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettlementItemResponseDto _$SettlementItemResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SettlementItemResponseDto(
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
      totalPrice: (json['totalPrice'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SettlementItemResponseDtoToJson(
        SettlementItemResponseDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
      'totalPrice': instance.totalPrice,
    };
