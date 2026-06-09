import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_list_response_dto.dart';
import 'package:cash_log_app/feature/domain/use_case/get_notification_list_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/read_alert_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/read_all_alert_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@injectable
class NotificationViewModel extends ChangeNotifier {
  final GetNotificationListUseCase _getNotificationListUseCase;
  final ReadAlertUseCase _readAlertUseCase;
  final ReadAllAlertUseCase _readAllAlertUseCase;

  NotificationListResponseDto? _notificationList;
  NotificationListResponseDto? get notificationList => _notificationList;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  bool _isNotificationLoading = false;
  bool get isNotificationLoading => _isNotificationLoading;

  bool _isDisposed = false;

  NotificationViewModel(
      this._getNotificationListUseCase,
      this._readAlertUseCase,
      this._readAllAlertUseCase
  );

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  Future<void> init() async {
    await Future.wait([
      getNotificationList(),
      readAllNotification(),
    ]);
  }

  @override
  void notifyListeners() {
    if (!_isDisposed) super.notifyListeners();
  }

  Future<bool> getNotificationList() async {
    return handleApi(
      request: () => _getNotificationListUseCase.execute(),
      onLoadingStart: () {
        _isNotificationLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isNotificationLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        _notificationList = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<bool> readNotification(int id) async {
    return handleApi(
      request: () => _readAlertUseCase.execute(id),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isNotificationLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        // await getNotificationList();
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<bool> readAllNotification() async {
    return handleApi(
      request: () => _readAllAlertUseCase.execute(),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  void clearErrorState() {
    _errorState = null;
  }
}