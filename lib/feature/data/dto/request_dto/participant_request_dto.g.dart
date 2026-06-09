// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'participant_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParticipantRequestDto _$ParticipantRequestDtoFromJson(
        Map<String, dynamic> json) =>
    ParticipantRequestDto(
      userId: json['userId'] as String,
      owedAmount: (json['owedAmount'] as num).toInt(),
      paymentStatus: json['paymentStatus'] as String,
    );

Map<String, dynamic> _$ParticipantRequestDtoToJson(
        ParticipantRequestDto instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'owedAmount': instance.owedAmount,
      'paymentStatus': instance.paymentStatus,
    };
