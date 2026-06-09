// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expenses_list_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExpensesListRequestDto _$ExpensesListRequestDtoFromJson(
        Map<String, dynamic> json) =>
    ExpensesListRequestDto(
      startDate: ExpensesListRequestDto._fromJson(json['startDate'] as String),
      endDate: ExpensesListRequestDto._fromJson(json['endDate'] as String),
      page: (json['page'] as num).toInt(),
      size: (json['size'] as num).toInt(),
    );

Map<String, dynamic> _$ExpensesListRequestDtoToJson(
        ExpensesListRequestDto instance) =>
    <String, dynamic>{
      'startDate': ExpensesListRequestDto._toJson(instance.startDate),
      'endDate': ExpensesListRequestDto._toJson(instance.endDate),
      'page': instance.page,
      'size': instance.size,
    };
