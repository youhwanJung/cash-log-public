import 'package:cash_log_app/core/error/api_result.dart';

abstract class PresenceRepository {
  Future<ApiResult<void>> heartbeat();
}