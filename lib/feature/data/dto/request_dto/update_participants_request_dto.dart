import 'package:cash_log_app/feature/data/dto/request_dto/participant_request_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_participants_request_dto.g.dart';

@JsonSerializable()
class UpdateParticipantsRequestDto {
  final List<ParticipantRequestDto> modifyParticipants;

  UpdateParticipantsRequestDto({required this.modifyParticipants});

  factory UpdateParticipantsRequestDto.fromJson(Map<String, dynamic> json) =>
      _$UpdateParticipantsRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateParticipantsRequestDtoToJson(this);
}