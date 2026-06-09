// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'participant_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParticipantResponseDto _$ParticipantResponseDtoFromJson(
        Map<String, dynamic> json) =>
    ParticipantResponseDto(
      participantId: (json['participantId'] as num).toInt(),
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      owedAmount: (json['owedAmount'] as num).toInt(),
      paymentStatus: json['paymentStatus'] as String,
      userProfileImageUrl: json['userProfileImageUrl'] as String?,
    );

Map<String, dynamic> _$ParticipantResponseDtoToJson(
        ParticipantResponseDto instance) =>
    <String, dynamic>{
      'participantId': instance.participantId,
      'userId': instance.userId,
      'userName': instance.userName,
      'owedAmount': instance.owedAmount,
      'paymentStatus': instance.paymentStatus,
      'userProfileImageUrl': instance.userProfileImageUrl,
    };
