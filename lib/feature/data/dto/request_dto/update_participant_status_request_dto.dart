import 'package:json_annotation/json_annotation.dart';

part 'update_participant_status_request_dto.g.dart';

@JsonSerializable()
class UpdateParticipantStatusRequestDto {
  final String paymentStatus;

  UpdateParticipantStatusRequestDto({
    required this.paymentStatus
  });

  factory UpdateParticipantStatusRequestDto.fromJson(Map<String, dynamic> json) =>
      _$UpdateParticipantStatusRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateParticipantStatusRequestDtoToJson(this);
}