import 'dart:async';

import 'package:cash_log_app/core/navigation/app_navigator.dart';
import 'package:cash_log_app/core/network/api_endpoints.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/util/logger.dart';
import 'package:cash_log_app/env_keys.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/refresh_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/login_response_dto.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioClient {
  static Dio createDio({
    required String baseUrl,
    required Duration connectTimeout,
    required Duration receiveTimeout,
  }) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: connectTimeout,
        receiveTimeout: receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json'
        }
      )
    );

    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
        ),
      );
    }

    dio.interceptors.add(
      InterceptorsWrapper(
          onRequest: (options, handler) async {
            const noAuthPaths = [
              ApiEndPoints.login,
              ApiEndPoints.signup,
              ApiEndPoints.refresh,
              ApiEndPoints.socialLogin,
              ApiEndPoints.signupSocial,
              ApiEndPoints.findEmailByPhone,
              ApiEndPoints.resetPssword,
              ApiEndPoints.sendPhoneSmsCode,
              ApiEndPoints.verifyPhoneSmsCode,
              ApiEndPoints.sendEmailCode,
              ApiEndPoints.verifyEmailCode
            ];

            if (options.contentType != 'multipart/form-data') {
              options.headers['Content-Type'] = 'application/json';
              options.headers['Accept'] = 'application/json';
            }

            final requiresAuth = !noAuthPaths.contains(options.path);

            if (requiresAuth) {
              final isExpired = await _isAccessTokenExpired();

              if (isExpired) {
                final refreshed = await _tryRefresh(dio);
                if (!refreshed) {
                  AppNavigator.showTokenErrorSheet();
                  return handler.reject(
                    DioException(
                      requestOptions: options,
                      type: DioExceptionType.cancel,
                      error: 'TOKEN_ERROR',
                    ),
                  );
                }
              }

              final accessToken = await SecureStorage.getAccessToken();
              if (accessToken != null) {
                options.headers['Authorization'] = 'Bearer $accessToken';
              }
            }

            return handler.next(options);
          },
        onError: (error, handler) async {
          return handler.next(error);
        }
      )
    );
    return dio;
  }

  static Future<bool> _isAccessTokenExpired() async {
    final expiresIn = await SecureStorage.getAccessTokenExpiresIn();
    if (expiresIn == null) return true;

    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    return now >= (expiresIn - 60);
  }

  static bool _isRefreshing = false;
  static Completer<bool>? _refreshCompleter;

  /// Refresh Token으로 Access Token 갱신
  static Future<bool> _tryRefresh(Dio dio) async {

    if (_isRefreshing) {
      return _refreshCompleter!.future;
    }

    _isRefreshing = true;
    _refreshCompleter = Completer<bool>();

    final refreshToken = await SecureStorage.getRefreshToken();
    final refreshExpiresIn = await SecureStorage.getRefreshTokenExpiresIn();

    if (refreshToken == null) {
      appLog('[_tryRefresh] ❌ Refresh Token 없음');
      _isRefreshing = false;
      _refreshCompleter!.complete(false);
      return false;
    }

    if (refreshExpiresIn == null) {  // ✅ null 체크 추가
      appLog('[_tryRefresh] ❌ Refresh Token 만료일 없음');
      _isRefreshing = false;
      _refreshCompleter!.complete(false);
      return false;
    }

    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    if (now >= refreshExpiresIn) {
      appLog('[_tryRefresh] ❌ Refresh Token 만료됨');
      _isRefreshing = false;
      _refreshCompleter!.complete(false);
      return false;
    }
    try {
      appLog(refreshToken);
      appLog('[_tryRefresh] 🔄 Refresh Token으로 Access Token 갱신 요청 중...');

      final plainDio = Dio(BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ));

      final response = await plainDio.post(
        "https://cashlog-main.duckdns.org${ApiEndPoints.refresh}",
        data: RefreshRequestDto(refreshToken: refreshToken).toJson(),
      );

      appLog('[_tryRefresh] 📡 응답 상태코드: ${response.statusCode}');
      appLog('[_tryRefresh] 📦 응답 데이터: ${response.data}');

      if (response.statusCode == 200) {
        final loginDto = LoginResponseDto.fromJson(response.data['data']);

        final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
        final accessTokenExpiry = (now + loginDto.accessTokenExpiresIn).toString();
        final refreshTokenExpiry = (now + loginDto.refreshTokenExpiresIn).toString();

        await SecureStorage.saveTokens(
          accessToken: loginDto.accessToken,
          refreshToken: loginDto.refreshToken,
          accessTokenExpiresIn: accessTokenExpiry,
          refreshTokenExpiresIn: refreshTokenExpiry,
        );
        _isRefreshing = false;
        _refreshCompleter!.complete(true);

        appLog('[_tryRefresh] ✅ 토큰 갱신 성공');
        appLog('[_tryRefresh] 🔑 새 Access Token: ${loginDto.accessToken}');
        appLog('[_tryRefresh] 🔑 새 Refresh Token: ${loginDto.refreshToken}');
        appLog('[_tryRefresh] ⏰ Access Token 만료: $accessTokenExpiry');
        appLog('[_tryRefresh] ⏰ Refresh Token 만료: $refreshTokenExpiry');

        return true;
      }
    } catch (e) {
      if (e is DioException) {
        _isRefreshing = false;
        _refreshCompleter!.complete(false);
        appLog('[_tryRefresh] ❌ 상태코드: ${e.response?.statusCode}');
        appLog('[_tryRefresh] ❌ 요청 URL: ${e.requestOptions.uri}');
        appLog('[_tryRefresh] ❌ 요청 데이터: ${e.requestOptions.data}');
        appLog('[_tryRefresh] ❌ 응답 데이터: ${e.response?.data}'); // ← 서버 에러 메시지
      }
      return false;
    }
    return false;
  }
}