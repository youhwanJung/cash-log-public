// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parse_expense_item_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParseExpenseItemResponseDto _$ParseExpenseItemResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ParseExpenseItemResponseDto(
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
      totalPrice: (json['totalPrice'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ParseExpenseItemResponseDtoToJson(
        ParseExpenseItemResponseDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
      'totalPrice': instance.totalPrice,
    };
