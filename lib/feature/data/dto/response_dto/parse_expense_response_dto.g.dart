// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parse_expense_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParseExpenseResponseDto _$ParseExpenseResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ParseExpenseResponseDto(
      storeName: json['storeName'] as String?,
      businessNumber: json['businessNumber'] as String?,
      address: json['address'] as String?,
      totalAmount: (json['totalAmount'] as num?)?.toInt(),
      paymentDate: json['paymentDate'] as String?,
      category: json['category'] as String?,
      description: json['description'] as String?,
      items: (json['items'] as List<dynamic>)
          .map((e) =>
              ParseExpenseItemResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      expenseImages: (json['expenseImages'] as List<dynamic>?)
          ?.map((e) =>
              ExpenseImageResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ParseExpenseResponseDtoToJson(
        ParseExpenseResponseDto instance) =>
    <String, dynamic>{
      'storeName': instance.storeName,
      'businessNumber': instance.businessNumber,
      'address': instance.address,
      'totalAmount': instance.totalAmount,
      'paymentDate': instance.paymentDate,
      'category': instance.category,
      'description': instance.description,
      'items': instance.items,
      'expenseImages': instance.expenseImages,
    };
