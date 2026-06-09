// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_stats_daily_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseStatsDailyResponseDto _$ExpenseStatsDailyResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ExpenseStatsDailyResponseDto(
      expenseId: (json['expenseId'] as num).toInt(),
      name: json['name'] as String,
      category: json['category'] as String,
      createdAt: json['createdAt'] as String,
      amount: (json['amount'] as num).toInt(),
      runningTotal: (json['runningTotal'] as num).toInt(),
    );

Map<String, dynamic> _$ExpenseStatsDailyResponseDtoToJson(
        ExpenseStatsDailyResponseDto instance) =>
    <String, dynamic>{
      'expenseId': instance.expenseId,
      'name': instance.name,
      'category': instance.category,
      'createdAt': instance.createdAt,
      'amount': instance.amount,
      'runningTotal': instance.runningTotal,
    };
