import 'package:json_annotation/json_annotation.dart';

part 'participant_response_dto.g.dart';

@JsonSerializable()
class ParticipantResponseDto {
  final int participantId;
  final String userId;
  final String userName;
  final int owedAmount;
  final String paymentStatus;
  final String? userProfileImageUrl;

  ParticipantResponseDto({
    required this.participantId,
    required this.userId,
    required this.userName,
    required this.owedAmount,
    required this.paymentStatus,
    this.userProfileImageUrl,
  });

  factory ParticipantResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ParticipantResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ParticipantResponseDtoToJson(this);
}
