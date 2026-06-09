// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_participant_status_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateParticipantStatusRequestDto _$UpdateParticipantStatusRequestDtoFromJson(
        Map<String, dynamic> json) =>
    UpdateParticipantStatusRequestDto(
      paymentStatus: json['paymentStatus'] as String,
    );

Map<String, dynamic> _$UpdateParticipantStatusRequestDtoToJson(
        UpdateParticipantStatusRequestDto instance) =>
    <String, dynamic>{
      'paymentStatus': instance.paymentStatus,
    };
