// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_day_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseDayResponseDto _$ExpenseDayResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ExpenseDayResponseDto(
      date: json['date'] as String,
      totalAmount: (json['totalAmount'] as num).toInt(),
    );

Map<String, dynamic> _$ExpenseDayResponseDtoToJson(
        ExpenseDayResponseDto instance) =>
    <String, dynamic>{
      'date': instance.date,
      'totalAmount': instance.totalAmount,
    };
