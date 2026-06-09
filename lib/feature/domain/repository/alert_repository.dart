import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_read_all_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_response_dto.dart';

abstract class AlertRepository {
  Future<ApiResult<NotificationListResponseDto>> getNotificationList();
  Future<ApiResult<NotificationItemResponseDto>> readAlert(int id);
  Future<ApiResult<NotificationReadAllResponseDto>> readAllAlert();
}