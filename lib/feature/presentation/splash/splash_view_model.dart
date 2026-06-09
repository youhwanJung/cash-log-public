import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/util/api_handler.dart' show handleApi;
import 'package:cash_log_app/core/util/logger.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/refresh_request_dto.dart';
import 'package:cash_log_app/feature/domain/repository/recent_keyword_repository.dart';
import 'package:cash_log_app/feature/domain/use_case/refresh_token_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@injectable
class SplashViewModel extends ChangeNotifier {
  final RefreshTokenUseCase _refreshTokenUseCase;
  final RecentKeywordRepository _keywordRepository;

  SplashViewModel(
      this._refreshTokenUseCase,
      this._keywordRepository,
  );

  Future<bool> checkAutoLogin() async {
    try {
      await _keywordRepository.removeExpired();
      await Future.delayed(const Duration(seconds: 2));

      // 1. Access Token 확인
      final accessToken = await SecureStorage.getAccessToken();
      if (accessToken == null) {
        appLog('[SplashViewModel] Access Token 없음 → 로그인 이동');
        return false;
      }
      appLog('[SplashViewModel] Access Token 존재');

      // 2. Access Token 만료 확인
      final expiresIn = await SecureStorage.getAccessTokenExpiresIn();
      if (expiresIn == null) {
        appLog('[SplashViewModel] Access Token 만료일 없음 → 로그인 이동');
        return false;
      }

      final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final accessTokenExpiryDate = DateTime.fromMillisecondsSinceEpoch(expiresIn * 1000);
      appLog('[SplashViewModel] Access Token 만료일: '
          '${accessTokenExpiryDate.year}년 ${accessTokenExpiryDate.month}월 ${accessTokenExpiryDate.day}일 '
          '${accessTokenExpiryDate.hour}시 ${accessTokenExpiryDate.minute}분 ${accessTokenExpiryDate.second}초');

      final isAccessTokenValid = expiresIn > now;

      if (isAccessTokenValid) {
        appLog('[SplashViewModel] Access Token 유효 → 홈 이동');
        return true;
      }
      appLog('[SplashViewModel] Access Token 만료됨 → Refresh Token 확인');

      // 3. Refresh Token 확인
      final refreshToken = await SecureStorage.getRefreshToken();
      if (refreshToken == null) {
        appLog('[SplashViewModel] Refresh Token 없음 → 로그인 이동');
        return false;
      }
      appLog('[SplashViewModel] Refresh Token 존재');

      // 4. Refresh Token 만료 확인
      final refreshExpiresIn = await SecureStorage.getRefreshTokenExpiresIn();
      if (refreshExpiresIn == null) {
        appLog('[SplashViewModel] Refresh Token 만료일 없음 → 로그인 이동');
        return false;
      }

      final refreshTokenExpiryDate = DateTime.fromMillisecondsSinceEpoch(refreshExpiresIn * 1000);
      appLog('[SplashViewModel] Refresh Token 만료일: '
          '${refreshTokenExpiryDate.year}년 ${refreshTokenExpiryDate.month}월 ${refreshTokenExpiryDate.day}일 '
          '${refreshTokenExpiryDate.hour}시 ${refreshTokenExpiryDate.minute}분 ${refreshTokenExpiryDate.second}초');

      final isRefreshTokenValid = refreshExpiresIn > now;

      if (!isRefreshTokenValid) {
        appLog('[SplashViewModel] Refresh Token 만료됨 → 토큰 삭제 후 로그인 이동');
        await SecureStorage.clearTokens();
        return false;
      }

      // 5. Refresh Token으로 Access Token 갱신
      final result = await _refreshToken(refreshToken);
      if (!result) {
        appLog('[SplashViewModel] Refresh API 실패 → 로그인 이동');
        await SecureStorage.clearTokens();
        return false;
      }

      appLog('[SplashViewModel] Refresh 성공 → 홈 이동');
      return true;

    } catch (e) {
      appLog('[SplashViewModel] 에러 발생: $e');
      return false;
    }
  }

  /// 리프래쉬 토큰으로 accessToken 요청
  Future<bool> _refreshToken(String refreshToken) async {
    return handleApi(
      request: () => _refreshTokenUseCase.execute(RefreshRequestDto(
        refreshToken: refreshToken
      )),
      onLoadingStart: () {

      },
      onLoadingEnd: () {

      },
      onSuccess: (data) async {

      },
      onError: (error) async {

      }
    );
  }
}