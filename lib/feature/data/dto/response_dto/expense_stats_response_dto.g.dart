// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_stats_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpenseStatsResponseDto _$ExpenseStatsResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ExpenseStatsResponseDto(
      previous: ExpenseAmountResponseDto.fromJson(
          json['previous'] as Map<String, dynamic>),
      current: ExpenseAmountResponseDto.fromJson(
          json['current'] as Map<String, dynamic>),
      diff: ExpenseAmountResponseDto.fromJson(
          json['diff'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ExpenseStatsResponseDtoToJson(
        ExpenseStatsResponseDto instance) =>
    <String, dynamic>{
      'previous': instance.previous,
      'current': instance.current,
      'diff': instance.diff,
    };
