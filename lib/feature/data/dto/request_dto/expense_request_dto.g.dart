// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseRequestDto _$ExpenseRequestDtoFromJson(Map<String, dynamic> json) =>
    ExpenseRequestDto(
      storeName: json['storeName'] as String?,
      businessNumber: json['businessNumber'] as String?,
      address: json['address'] as String?,
      totalAmount: (json['totalAmount'] as num?)?.toInt(),
      paymentDate: json['paymentDate'] as String?,
      category: json['category'] as String?,
      description: json['description'] as String?,
      items: (json['items'] as List<dynamic>?)
          ?.map(
              (e) => ExpenseItemRequestDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ExpenseRequestDtoToJson(ExpenseRequestDto instance) =>
    <String, dynamic>{
      'storeName': instance.storeName,
      'businessNumber': instance.businessNumber,
      'address': instance.address,
      'totalAmount': instance.totalAmount,
      'paymentDate': instance.paymentDate,
      'category': instance.category,
      'description': instance.description,
      'items': instance.items,
    };
