// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_amount_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseAmountResponseDto _$ExpenseAmountResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ExpenseAmountResponseDto(
      dayAmount: (json['dayAmount'] as num).toInt(),
      weekAmount: (json['weekAmount'] as num).toInt(),
      monthAmount: (json['monthAmount'] as num).toInt(),
      yearAmount: (json['yearAmount'] as num).toInt(),
    );

Map<String, dynamic> _$ExpenseAmountResponseDtoToJson(
        ExpenseAmountResponseDto instance) =>
    <String, dynamic>{
      'dayAmount': instance.dayAmount,
      'weekAmount': instance.weekAmount,
      'monthAmount': instance.monthAmount,
      'yearAmount': instance.yearAmount,
    };
