// core/util/api_handler.dart
import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/core/util/error_state.dart';

Future<bool> handleApi<T>({
  required Future<ApiResult<T>> Function() request,
  required void Function() onLoadingStart,
  required void Function() onLoadingEnd,
  required Future<void> Function(T data) onSuccess,
  required void Function(ErrorState error) onError,
}) async {
  onLoadingStart();

  try {
    final result = await request();
    switch (result) {
      case ApiSuccess<T>(data: final data):
        await onSuccess(data);
        return true;
      case ApiFailure<T>(error: final error):
        onError(ErrorState(
          title: '오류',
          message: error.message,
          errorCode: error.code,
        ));
        return false;
    }
  } catch (e) {
    onError(ErrorState(
      title: '오류',
      message: '잠시 후 다시 시도해 주세요.',
      errorCode: '',
    ));
    return false;
  } finally {
    onLoadingEnd();
  }
}