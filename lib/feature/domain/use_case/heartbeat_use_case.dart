import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/domain/repository/presence_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class HeartbeatUseCase {
  final PresenceRepository _repository;

  HeartbeatUseCase(this._repository);

  Future<ApiResult<void>> execute() async {
    return await _repository.heartbeat();
  }
}