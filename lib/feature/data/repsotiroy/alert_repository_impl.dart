import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/core/error/safe_api_call.dart';
import 'package:cash_log_app/core/network/api_service.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_read_all_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/alert_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AlertRepository)
class AlertRepositoryImpl implements AlertRepository {
  final ApiService _apiService;

  AlertRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<NotificationListResponseDto>> getNotificationList() {
    return safeApiCall(() => _apiService.getNotificationList());
  }

  @override
  Future<ApiResult<NotificationItemResponseDto>> readAlert(int id) {
    return safeApiCall(() => _apiService.readAlert(id));
  }

  @override
  Future<ApiResult<NotificationReadAllResponseDto>> readAllAlert() {
    return safeApiCall(() => _apiService.readAllAlert());
  }
}

