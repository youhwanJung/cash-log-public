import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/use_case/disable_user_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_my_info_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@injectable
class MyMenuViewModel extends ChangeNotifier {
  GetMyInfoUseCase _getMyInfoUseCase;

  MyMenuViewModel(
    this._getMyInfoUseCase,
  );

  UserResponseDto? _userInfo;

  UserResponseDto? get userInfo => _userInfo;

  ErrorState? _errorState;

  ErrorState? get errorState => _errorState;

  bool _isLoading = false;
  bool get isLoading => _isLoading;


  /// 내 정보 가져오기.
  Future<bool> getMyInfo() async {
    return handleApi(
      request: () => _getMyInfoUseCase.execute(),
      onLoadingStart: () {
        _isLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        _userInfo = data;
        await SecureStorage.saveUserInfo(data);
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  void clearErrorState() {
    _errorState = null;
  }
}
