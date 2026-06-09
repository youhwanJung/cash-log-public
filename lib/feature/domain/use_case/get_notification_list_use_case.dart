import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_list_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/alert_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetNotificationListUseCase {
  final AlertRepository _repository;

  GetNotificationListUseCase(this._repository);

  Future<ApiResult<NotificationListResponseDto>> execute() async {
    return await _repository.getNotificationList();
  }
}
