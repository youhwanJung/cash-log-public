import 'package:cash_log_app/feature/data/dto/response_dto/notification_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification_read_all_response_dto.g.dart';

@JsonSerializable()
class NotificationReadAllResponseDto {
  final String nickname;
  final int updatedCount;

  NotificationReadAllResponseDto({
    required this.nickname,
    required this.updatedCount,
  });

  factory NotificationReadAllResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationReadAllResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationReadAllResponseDtoToJson(this);
}
