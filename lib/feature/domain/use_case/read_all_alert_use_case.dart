import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_read_all_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/alert_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ReadAllAlertUseCase {
  final AlertRepository _repository;

  ReadAllAlertUseCase(this._repository);

  Future<ApiResult<NotificationReadAllResponseDto>> execute() async {
    return await _repository.readAllAlert();
  }
}
