import 'package:json_annotation/json_annotation.dart';

part 'notification_response_dto.g.dart';

@JsonSerializable()
class NotificationItemResponseDto {
  final int id;
  final String type;
  final String message;
  final bool isRead;
  final DateTime createdAt;

  NotificationItemResponseDto({
    required this.id,
    required this.type,
    required this.message,
    required this.isRead,
    required this.createdAt,
  });

  factory NotificationItemResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationItemResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationItemResponseDtoToJson(this);
}
