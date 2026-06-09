import 'package:cash_log_app/feature/data/dto/response_dto/notification_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification_list_response_dto.g.dart';

@JsonSerializable()
class NotificationListResponseDto {
  final List<NotificationItemResponseDto> data;
  final int page;
  final int size;
  final int totalElements;
  final int totalPages;
  final bool isFirst;
  final bool isLast;
  final bool? hasUnread;

  NotificationListResponseDto({
    required this.data,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
    required this.isFirst,
    required this.isLast,
    this.hasUnread,
  });

  factory NotificationListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationListResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationListResponseDtoToJson(this);
}
