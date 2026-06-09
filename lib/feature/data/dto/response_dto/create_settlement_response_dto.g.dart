// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_settlement_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateSettlementResponseDto _$CreateSettlementResponseDtoFromJson(
        Map<String, dynamic> json) =>
    CreateSettlementResponseDto(
      settlementId: (json['settlementId'] as num).toInt(),
      settlementName: json['settlementName'] as String?,
      payerUserId: json['payerUserId'] as String?,
      payerUserName: json['payerUserName'] as String?,
      totalAmount: (json['totalAmount'] as num?)?.toInt(),
      settlementCategory: json['settlementCategory'] as String?,
      totalParticipants: (json['totalParticipants'] as num?)?.toInt(),
      settlementStatus: json['settlementStatus'] as String?,
      dueDate: json['dueDate'] == null
          ? null
          : DateTime.parse(json['dueDate'] as String),
      paymentDate: json['paymentDate'] == null
          ? null
          : DateTime.parse(json['paymentDate'] as String),
      createdDate: json['createdDate'] == null
          ? null
          : DateTime.parse(json['createdDate'] as String),
      settlementOption: json['settlementOption'] == null
          ? null
          : SettlementOptionResponseDto.fromJson(
              json['settlementOption'] as Map<String, dynamic>),
      participants: (json['participants'] as List<dynamic>?)
          ?.map(
              (e) => ParticipantResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      settlementImages: (json['settlementImages'] as List<dynamic>?)
          ?.map((e) =>
              SettlementImageResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      settlementItems: (json['settlementItems'] as List<dynamic>?)
          ?.map((e) =>
              SettlementItemResponseDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CreateSettlementResponseDtoToJson(
        CreateSettlementResponseDto instance) =>
    <String, dynamic>{
      'settlementId': instance.settlementId,
      'settlementName': instance.settlementName,
      'payerUserId': instance.payerUserId,
      'payerUserName': instance.payerUserName,
      'totalAmount': instance.totalAmount,
      'totalParticipants': instance.totalParticipants,
      'settlementStatus': instance.settlementStatus,
      'settlementCategory': instance.settlementCategory,
      'dueDate': instance.dueDate?.toIso8601String(),
      'createdDate': instance.createdDate?.toIso8601String(),
      'paymentDate': instance.paymentDate?.toIso8601String(),
      'settlementOption': instance.settlementOption,
      'participants': instance.participants,
      'settlementImages': instance.settlementImages,
      'settlementItems': instance.settlementItems,
    };
