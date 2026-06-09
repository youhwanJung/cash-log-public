// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseResponseDto _$ExpenseResponseDtoFromJson(Map<String, dynamic> json) =>
    ExpenseResponseDto(
      expenseId: (json['expenseId'] as num).toInt(),
      totalAmount: (json['totalAmount'] as num).toInt(),
      paymentDate: DateTime.parse(json['paymentDate'] as String),
      category: json['category'] as String,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$ExpenseResponseDtoToJson(ExpenseResponseDto instance) =>
    <String, dynamic>{
      'expenseId': instance.expenseId,
      'totalAmount': instance.totalAmount,
      'paymentDate': instance.paymentDate.toIso8601String(),
      'category': instance.category,
      'description': instance.description,
    };
