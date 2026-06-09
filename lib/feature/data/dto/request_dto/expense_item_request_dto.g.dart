// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_item_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseItemRequestDto _$ExpenseItemRequestDtoFromJson(
        Map<String, dynamic> json) =>
    ExpenseItemRequestDto(
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
      itemTotal: (json['itemTotal'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ExpenseItemRequestDtoToJson(
        ExpenseItemRequestDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
      'itemTotal': instance.itemTotal,
    };
