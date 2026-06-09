// online_status_view_model.dart
import 'dart:async';

import 'package:cash_log_app/feature/domain/use_case/heartbeat_use_case.dart';
import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class OnlineStatusViewModel extends ChangeNotifier {
  final HeartbeatUseCase _heartbeatUseCase;
  Timer? _timer;

  OnlineStatusViewModel(this._heartbeatUseCase);

  void start() {
    _timer?.cancel();
    _sendOnlineStatus();
    _timer = Timer.periodic(
      const Duration(seconds: 45),
          (_) => _sendOnlineStatus(),
    );
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  Future<void> _sendOnlineStatus() async {
    await _heartbeatUseCase.execute();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}