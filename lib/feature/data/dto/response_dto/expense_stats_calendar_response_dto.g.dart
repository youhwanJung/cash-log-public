// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_stats_calendar_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseStatsCalendarResponseDto _$ExpenseStatsCalendarResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ExpenseStatsCalendarResponseDto(
      month: json['month'] as String,
      days: (json['days'] as List<dynamic>)
          .map((e) => ExpenseDayResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      monthTotalAmount: (json['monthTotalAmount'] as num).toInt(),
    );

Map<String, dynamic> _$ExpenseStatsCalendarResponseDtoToJson(
        ExpenseStatsCalendarResponseDto instance) =>
    <String, dynamic>{
      'month': instance.month,
      'days': instance.days,
      'monthTotalAmount': instance.monthTotalAmount,
    };
