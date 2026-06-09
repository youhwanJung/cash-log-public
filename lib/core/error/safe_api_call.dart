import 'package:cash_log_app/core/error/api_error.dart';
import 'package:cash_log_app/core/error/api_result.dart';
import 'package:dio/dio.dart';
import 'package:cash_log_app/core/network/api_response.dart';

Future<ApiResult<T>> safeApiCall<T>(
    Future<ApiResponse<T>> Function() call,
    ) async {
  try {
    final response = await call();

    if (response.data != null && response.status == 200) {
      return ApiSuccess(response.data as T);
    } else {
      return ApiFailure(
        ApiError(
          status: response.status,
          code: response.code,
          message: response.message,
        ),
      );
    }
  } on DioException catch (e) {
    final data = e.response?.data;

    if (e.error == 'TOKEN_ERROR') {
      return const ApiFailure(
        ApiError(
          code: 'TOKEN_ERROR',
          message: '다시 로그인해주세요.',
        ),
      );
    }

    if (e.error == 'USER_AUTH_NOT_FOUND') {
      return const ApiFailure(
        ApiError(
          code: 'USER_AUTH_NOT_FOUND',
          message: '사용자 인증정보를 찾을 수 없습니다.',
        ),
      );
    }

    return ApiFailure(
      ApiError(
        status: data?['status'],
        code: data?['code'] ?? 'DIO_ERROR',
        message: data?['message'] ?? '요청에 실패했습니다.',
      ),
    );
  } catch (e) {
    print(e);
    return const ApiFailure(
      ApiError(
        code: 'UNKNOWN',
        message: '알 수 없는 오류가 발생했습니다.',
      ),
    );
  }
}
