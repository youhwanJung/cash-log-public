// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_participants_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateParticipantsRequestDto _$UpdateParticipantsRequestDtoFromJson(
        Map<String, dynamic> json) =>
    UpdateParticipantsRequestDto(
      modifyParticipants: (json['modifyParticipants'] as List<dynamic>)
          .map((e) => ParticipantRequestDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UpdateParticipantsRequestDtoToJson(
        UpdateParticipantsRequestDto instance) =>
    <String, dynamic>{
      'modifyParticipants': instance.modifyParticipants,
    };
