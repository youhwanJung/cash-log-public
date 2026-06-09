import 'package:cash_log_app/core/util/logger.dart';
import 'package:flutter/material.dart';

class TabReselectNotifier extends ChangeNotifier {
  int? _lastIndex;
  int? _reselectedIndex;

  int? get reselectedIndex => _reselectedIndex;

  void onTabChanged(int newIndex) {
    appLog("라스트 인덱스 : $_lastIndex");
    appLog("새로운 인덱스 : $newIndex");

    // 이전 탭이 있고, 다른 탭을 거쳐서 다시 돌아온 경우
    if (_lastIndex != null &&
        _lastIndex != newIndex &&
        _reselectedIndex != newIndex) {
      _reselectedIndex = newIndex;

      notifyListeners();
    }
    _lastIndex = newIndex;
  }

  void forceRefresh(int index) {
    _reselectedIndex = index;
    notifyListeners();
  }

  /// 사용 후 초기화 (중복 트리거 방지)
  void clear() {
    _reselectedIndex = null;
  }
}
