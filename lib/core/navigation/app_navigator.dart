import 'package:cash_log_app/core/common_widget/confirm_bottom_sheet/app_confirm_bottom_sheet.dart';
import 'package:cash_log_app/core/navigation/app_router.dart';
import 'package:cash_log_app/core/navigation/app_route_path.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:go_router/go_router.dart';

class AppNavigator {
  static bool _isShowingTokenError = false;

  static void showTokenErrorSheet() {
    if (_isShowingTokenError) return;
    _isShowingTokenError = true;

    final context = AppRouter.navigatorKey.currentContext;
    if (context == null) {
      _isShowingTokenError = false;
      return;
    }

    AppConfirmBottomSheet.show(
      context: context,
      type: AppConfirmBottomSheetType.warning,
      title: '로그인 만료',
      message: '보안을 위해 로그인이 만료되었습니다.\n계속하려면 다시 로그인해주세요.',
      onConfirm: () async {
        _isShowingTokenError = false;
        await SecureStorage.clearTokens();
        AppRouter.navigatorKey.currentContext?.go(AppRoutePath.LOGIN);
      },
      onCancel: () async {
        _isShowingTokenError = false;
        await SecureStorage.clearTokens();
        AppRouter.navigatorKey.currentContext?.go(AppRoutePath.LOGIN);
      },
    );
  }
}