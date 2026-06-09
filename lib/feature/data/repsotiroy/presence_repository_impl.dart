import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/core/error/safe_api_call.dart';
import 'package:cash_log_app/core/network/api_service.dart';
import 'package:cash_log_app/feature/domain/repository/presence_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: PresenceRepository)
class PresenceRepositoryImpl implements PresenceRepository {
  final ApiService _apiService;

  PresenceRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<void>> heartbeat() {
    return safeApiCall(() => _apiService.heartbeat());
  }
}