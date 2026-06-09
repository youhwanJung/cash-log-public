// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SettlementResponseDto _$SettlementResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SettlementResponseDto(
      settlementId: (json['settlementId'] as num).toInt(),
      settlementName: json['settlementName'] as String,
      payerUserId: json['payerUserId'] as String,
      payerUserName: json['payerUserName'] as String,
      totalAmount: (json['totalAmount'] as num).toInt(),
      totalParticipants: (json['totalParticipants'] as num).toInt(),
      settlementStatus: json['settlementStatus'] as String,
      dueDate: json['dueDate'] as String,
      paymentDate: json['paymentDate'] as String?,
      createdDate: json['createdDate'] as String,
      paidParticipants: (json['paidParticipants'] as num).toInt(),
      participants: (json['participants'] as List<dynamic>)
          .map(
              (e) => ParticipantResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      settlementOption: json['settlementOption'] == null
          ? null
          : SettlementOptionResponseDto.fromJson(
              json['settlementOption'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SettlementResponseDtoToJson(
        SettlementResponseDto instance) =>
    <String, dynamic>{
      'settlementId': instance.settlementId,
      'settlementName': instance.settlementName,
      'settlementStatus': instance.settlementStatus,
      'payerUserId': instance.payerUserId,
      'payerUserName': instance.payerUserName,
      'totalAmount': instance.totalAmount,
      'paymentDate': instance.paymentDate,
      'createdDate': instance.createdDate,
      'dueDate': instance.dueDate,
      'paidParticipants': instance.paidParticipants,
      'totalParticipants': instance.totalParticipants,
      'settlementOption': instance.settlementOption,
      'participants': instance.participants,
    };
