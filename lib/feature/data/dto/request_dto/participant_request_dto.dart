import 'package:json_annotation/json_annotation.dart';

part 'participant_request_dto.g.dart';

@JsonSerializable()
class ParticipantRequestDto {
  final String userId;
  final int owedAmount;
  final String paymentStatus;

  ParticipantRequestDto({
    required this.userId,
    required this.owedAmount,
    required this.paymentStatus,
  });

  factory ParticipantRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ParticipantRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ParticipantRequestDtoToJson(this);
}