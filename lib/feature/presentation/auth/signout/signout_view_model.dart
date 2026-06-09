import 'package:cash_log_app/core/common_widget/selection/app_check_box.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/disable_user_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_list_response_dto.dart';
import 'package:cash_log_app/feature/domain/use_case/disable_user_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_notification_list_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/read_alert_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/read_all_alert_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';


@injectable
class SignoutViewModel extends ChangeNotifier {
  DisableUserUseCase _disableUserUseCase;

  SignoutViewModel(
      this._disableUserUseCase,
  );

  bool _isDisableUserLoading = false;
  bool get isDisableUserLoading => _isDisableUserLoading;

  List<bool> withdrawlReasonChecked = [false, false, false, false, false];
  String etc = ''; // 기타 사항

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  bool _isDisposed = false;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  @override
  void notifyListeners() {
    if (!_isDisposed) super.notifyListeners();
  }

  void clearErrorState() {
    _errorState = null;
  }

  /// 내용 TextInput 값 변경.
  void onEtcChanged(String value) {
    etc = value;
    notifyListeners();
  }

  /// 개별 약관 동의 상태 변경.
  void onWithdrawlResonChanged(int index, AppCheckboxState state) {
    withdrawlReasonChecked[index] = state == AppCheckboxState.selected;
    notifyListeners();
  }

  /// 내 정보 가져오기.
  Future<bool> disableUser() async {
    return handleApi(
      request: () => _disableUserUseCase.execute(
        DisableUserRequestDto(reason: _buildReason())
      ),
      onLoadingStart: () {
        _isDisableUserLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isDisableUserLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        await SecureStorage.clearAll();
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  String? _buildReason() {
    final reasons = [
      '기능 쓰기가 어려워요.',
      '원하는 콘텐츠가 없어요.',
      '자주 사용하지 않게 돼요.',
      '개인정보 유출이 걱정돼요.',
      '기타 (직접 입력)',
    ];

    final selected = <String>[];
    for (int i = 0; i < withdrawlReasonChecked.length; i++) {
      if (withdrawlReasonChecked[i]) {
        if (i == 4 && etc.isNotEmpty) {
          selected.add('기타: $etc');
        } else {
          selected.add(reasons[i]);
        }
      }
    }

    return selected.join(', ');
  }
}