// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettlementRequestDto _$SettlementRequestDtoFromJson(
        Map<String, dynamic> json) =>
    SettlementRequestDto(
      settlementName: json['settlementName'] as String?,
      settlementCategory: json['settlementCategory'] as String?,
      payerUserId: json['payerUserId'] as String?,
      totalAmount: (json['totalAmount'] as num?)?.toInt(),
      createdDate: json['createdDate'] == null
          ? null
          : DateTime.parse(json['createdDate'] as String),
      dueDate: json['dueDate'] == null
          ? null
          : DateTime.parse(json['dueDate'] as String),
      paymentDate: json['paymentDate'] == null
          ? null
          : DateTime.parse(json['paymentDate'] as String),
      participants: (json['participants'] as List<dynamic>?)
          ?.map(
              (e) => ParticipantRequestDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      settlementOption: json['settlementOption'] == null
          ? null
          : SettlementOptionDto.fromJson(
              json['settlementOption'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SettlementRequestDtoToJson(
        SettlementRequestDto instance) =>
    <String, dynamic>{
      'settlementName': instance.settlementName,
      'settlementCategory': instance.settlementCategory,
      'payerUserId': instance.payerUserId,
      'totalAmount': instance.totalAmount,
      'paymentDate': instance.paymentDate?.toIso8601String(),
      'createdDate': instance.createdDate?.toIso8601String(),
      'dueDate': instance.dueDate?.toIso8601String(),
      'participants': instance.participants,
      'settlementOption': instance.settlementOption,
    };
