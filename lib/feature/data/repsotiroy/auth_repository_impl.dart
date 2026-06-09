import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/core/error/safe_api_call.dart';
import 'package:cash_log_app/core/network/api_service.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/util/logger.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/disable_user_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/login_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/refresh_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/reset_password_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_email_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_phone_sms_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_social_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/social_login_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/verify_phone_sms_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/disable_user_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/login_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/send_phone_sms_code_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/sign_up_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/social_login_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/auth_repository.dart';
import 'package:flutter_naver_login/flutter_naver_login.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  static const String naver = "NAVER";
  static const String kakao = "KAKAO";
  static const String google = "GOOGLE";

  final ApiService _apiService;

  AuthRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<LoginResponseDto>> login(LoginRequestDto requestDto) {
    return safeApiCall(() async {
      final response = await _apiService.login(requestDto);

      final loginDto = response.data;
      if (loginDto != null) {
        final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
        final accessTokenExpiry =
        (now + loginDto.accessTokenExpiresIn).toString();
        final refreshTokenExpiry =
        (now + loginDto.refreshTokenExpiresIn).toString();

        final accessTokenExpiryDate = DateTime.fromMillisecondsSinceEpoch(
            int.parse(accessTokenExpiry) * 1000
        );
        final refreshTokenExpiryDate = DateTime.fromMillisecondsSinceEpoch(
            int.parse(refreshTokenExpiry) * 1000
        );

        appLog('[Token] ⏰ Access Token 만료: '
            '${accessTokenExpiryDate.year}년 ${accessTokenExpiryDate.month}월 ${accessTokenExpiryDate.day}일 '
            '${accessTokenExpiryDate.hour}시 ${accessTokenExpiryDate.minute}분 ${accessTokenExpiryDate.second}초');

        appLog('[Token] ⏰ Refresh Token 만료: '
            '${refreshTokenExpiryDate.year}년 ${refreshTokenExpiryDate.month}월 ${refreshTokenExpiryDate.day}일 '
            '${refreshTokenExpiryDate.hour}시 ${refreshTokenExpiryDate.minute}분 ${refreshTokenExpiryDate.second}초');

        await SecureStorage.saveTokens(
          accessToken: loginDto.accessToken,
          refreshToken: loginDto.refreshToken,
          accessTokenExpiresIn: accessTokenExpiry,
          refreshTokenExpiresIn: refreshTokenExpiry,
        );
      }
      return response;
    });
  }

  @override
  Future<ApiResult<SignUpResponseDto>> signup(SignUpRequestDto requestDto) {
    return safeApiCall(() => _apiService.signup(requestDto));
  }

  @override
  Future<ApiResult<SignUpResponseDto>> signupSocial(
      SignUpSocialRequestDto requestDto) {
    return safeApiCall(() => _apiService.signupSocial(requestDto));
  }

  //
  @override
  Future<ApiResult<LoginResponseDto>> refresh(
      RefreshRequestDto requestDto) async {
    return safeApiCall(() async {
      final response = await _apiService.refresh(requestDto);
      final loginDto = response.data;
      if (loginDto != null) {
        final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
        final accessTokenExpiry =
        (now + loginDto.accessTokenExpiresIn).toString();
        final refreshTokenExpiry =
        (now + loginDto.refreshTokenExpiresIn).toString();

        final accessTokenExpiryDate = DateTime.fromMillisecondsSinceEpoch(
            int.parse(accessTokenExpiry) * 1000
        );
        final refreshTokenExpiryDate = DateTime.fromMillisecondsSinceEpoch(
            int.parse(refreshTokenExpiry) * 1000
        );

        print('[Token] ⏰ Access Token 만료: '
            '${accessTokenExpiryDate.year}년 ${accessTokenExpiryDate.month}월 ${accessTokenExpiryDate.day}일 '
            '${accessTokenExpiryDate.hour}시 ${accessTokenExpiryDate.minute}분 ${accessTokenExpiryDate.second}초');

        print('[Token] ⏰ Refresh Token 만료: '
            '${refreshTokenExpiryDate.year}년 ${refreshTokenExpiryDate.month}월 ${refreshTokenExpiryDate.day}일 '
            '${refreshTokenExpiryDate.hour}시 ${refreshTokenExpiryDate.minute}분 ${refreshTokenExpiryDate.second}초');

        await SecureStorage.saveTokens(
          accessToken: loginDto.accessToken,
          refreshToken: loginDto.refreshToken,
          accessTokenExpiresIn: accessTokenExpiry,
          refreshTokenExpiresIn: refreshTokenExpiry,
        );
      }
      return response;
    });
  }

  @override
  Future<ApiResult<SendPhoneSmsCodeResponseDto>> sendPhoneSmsCode(
      SendPhoneSmsCodeRequestDto requestDto) async {
    return await safeApiCall(
          () => _apiService.sendPhoneSmsCode(requestDto),
    );
  }

  @override
  Future<ApiResult<SendPhoneSmsCodeResponseDto>> verifyPhoneSmsCode(
      VerifyPhoneSmsCodeRequestDto requestDto) async {
    return await safeApiCall(
          () => _apiService.verifyPhoneSmsCode(requestDto),
    );
  }

  @override
  Future<ApiResult<SendPhoneSmsCodeResponseDto>> sendEmailCode(
      SendEmailCodeRequestDto requestDto) async {
    return await safeApiCall(
          () => _apiService.sendEmailCode(requestDto),
    );
  }

  @override
  Future<ApiResult<SendPhoneSmsCodeResponseDto>> verifyEmailCode(
      VerifyPhoneSmsCodeRequestDto requestDto) async {
    return await safeApiCall(
          () => _apiService.verifyEmailCode(requestDto),
    );
  }

  @override
  Future<ApiResult<SocialLoginResponseDto>> loginWithNaver() async {
    await FlutterNaverLogin.logOut();
    await FlutterNaverLogin.logIn();
    final token = await FlutterNaverLogin.getCurrentAccessToken();
    final accessToken = token.accessToken;

    SocialLoginRequestDto requestDto =
    SocialLoginRequestDto(socialProvider: naver, accessToken: accessToken);
    return safeApiCall(() async {
      final response = await _apiService.socialLogin(requestDto);
      final socialLogin = response.data;
      if (socialLogin != null) {
        if (!socialLogin.isNewUser &&
            socialLogin.accessToken != null &&
            socialLogin.refreshToken != null &&
            socialLogin.refreshTokenExpiresIn != null &&
            socialLogin.accessTokenExpiresIn != null
        ) {

          final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
          final accessTokenExpiry =
          (now + socialLogin.accessTokenExpiresIn!).toString();
          final refreshTokenExpiry =
          (now + socialLogin.refreshTokenExpiresIn!).toString();

          final accessTokenExpiryDate = DateTime.fromMillisecondsSinceEpoch(
              int.parse(accessTokenExpiry) * 1000
          );
          final refreshTokenExpiryDate = DateTime.fromMillisecondsSinceEpoch(
              int.parse(refreshTokenExpiry) * 1000
          );

          appLog('[Token] ⏰ Access Token 만료: '
              '${accessTokenExpiryDate.year}년 ${accessTokenExpiryDate.month}월 ${accessTokenExpiryDate.day}일 '
              '${accessTokenExpiryDate.hour}시 ${accessTokenExpiryDate.minute}분 ${accessTokenExpiryDate.second}초');

          appLog('[Token] ⏰ Refresh Token 만료: '
              '${refreshTokenExpiryDate.year}년 ${refreshTokenExpiryDate.month}월 ${refreshTokenExpiryDate.day}일 '
              '${refreshTokenExpiryDate.hour}시 ${refreshTokenExpiryDate.minute}분 ${refreshTokenExpiryDate.second}초');

          await SecureStorage.saveTokens(
            accessToken: socialLogin.accessToken!,
            refreshToken: socialLogin.refreshToken!,
            accessTokenExpiresIn: accessTokenExpiry,
            refreshTokenExpiresIn: refreshTokenExpiry,
          );
        }
      }
      return response;
    });
  }

  @override
  Future<ApiResult<SocialLoginResponseDto>> loginWithGoogle() async {
    final GoogleSignInAccount account =
    await GoogleSignIn.instance.authenticate();
    final auth = await account.authentication;
    final idToken = auth.idToken;

    SocialLoginRequestDto requestDto = SocialLoginRequestDto(
      socialProvider: google,
      accessToken: idToken ?? "",
    );
    return safeApiCall(() async {
      final response = await _apiService.socialLogin(requestDto);
      final socialLogin = response.data;
      if (socialLogin != null) {
        if (!socialLogin.isNewUser &&
            socialLogin.accessToken != null &&
            socialLogin.refreshToken != null &&
            socialLogin.refreshTokenExpiresIn != null &&
            socialLogin.accessTokenExpiresIn != null
        ) {

          final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
          final accessTokenExpiry =
          (now + socialLogin.accessTokenExpiresIn!).toString();
          final refreshTokenExpiry =
          (now + socialLogin.refreshTokenExpiresIn!).toString();

          final accessTokenExpiryDate = DateTime.fromMillisecondsSinceEpoch(
              int.parse(accessTokenExpiry) * 1000
          );
          final refreshTokenExpiryDate = DateTime.fromMillisecondsSinceEpoch(
              int.parse(refreshTokenExpiry) * 1000
          );

          appLog('[Token] ⏰ Access Token 만료: '
              '${accessTokenExpiryDate.year}년 ${accessTokenExpiryDate.month}월 ${accessTokenExpiryDate.day}일 '
              '${accessTokenExpiryDate.hour}시 ${accessTokenExpiryDate.minute}분 ${accessTokenExpiryDate.second}초');

          appLog('[Token] ⏰ Refresh Token 만료: '
              '${refreshTokenExpiryDate.year}년 ${refreshTokenExpiryDate.month}월 ${refreshTokenExpiryDate.day}일 '
              '${refreshTokenExpiryDate.hour}시 ${refreshTokenExpiryDate.minute}분 ${refreshTokenExpiryDate.second}초');

          await SecureStorage.saveTokens(
            accessToken: socialLogin.accessToken!,
            refreshToken: socialLogin.refreshToken!,
            accessTokenExpiresIn: accessTokenExpiry,
            refreshTokenExpiresIn: refreshTokenExpiry,
          );
        }
      }
      return response;
    });
  }

  @override
  Future<ApiResult<SocialLoginResponseDto>> loginWithKakao() async {
    final OAuthToken token = await UserApi.instance.loginWithKakaoTalk();

    SocialLoginRequestDto requestDto = SocialLoginRequestDto(
      socialProvider: kakao,
      accessToken: token.accessToken,
    );
    return safeApiCall(() async {
      final response = await _apiService.socialLogin(requestDto);
      final socialLogin = response.data;
      if (socialLogin != null) {
        if (!socialLogin.isNewUser &&
            socialLogin.accessToken != null &&
            socialLogin.refreshToken != null &&
            socialLogin.refreshTokenExpiresIn != null &&
            socialLogin.accessTokenExpiresIn != null
        ) {

          final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
          final accessTokenExpiry =
          (now + socialLogin.accessTokenExpiresIn!).toString();
          final refreshTokenExpiry =
          (now + socialLogin.refreshTokenExpiresIn!).toString();

          final accessTokenExpiryDate = DateTime.fromMillisecondsSinceEpoch(
              int.parse(accessTokenExpiry) * 1000
          );
          final refreshTokenExpiryDate = DateTime.fromMillisecondsSinceEpoch(
              int.parse(refreshTokenExpiry) * 1000
          );

          appLog('[Token] ⏰ Access Token 만료: '
              '${accessTokenExpiryDate.year}년 ${accessTokenExpiryDate.month}월 ${accessTokenExpiryDate.day}일 '
              '${accessTokenExpiryDate.hour}시 ${accessTokenExpiryDate.minute}분 ${accessTokenExpiryDate.second}초');

          appLog('[Token] ⏰ Refresh Token 만료: '
              '${refreshTokenExpiryDate.year}년 ${refreshTokenExpiryDate.month}월 ${refreshTokenExpiryDate.day}일 '
              '${refreshTokenExpiryDate.hour}시 ${refreshTokenExpiryDate.minute}분 ${refreshTokenExpiryDate.second}초');

          await SecureStorage.saveTokens(
            accessToken: socialLogin.accessToken!,
            refreshToken: socialLogin.refreshToken!,
            accessTokenExpiresIn: accessTokenExpiry,
            refreshTokenExpiresIn: refreshTokenExpiry,
          );
        }
      }
      return response;
    });
  }

  @override
  Future<ApiResult<UserResponseDto>> resetPassword(ResetPasswordRequestDto requestDto) async {
    return await safeApiCall(() => _apiService.resetPassword(requestDto),
    );
  }

  @override
  Future<ApiResult<DisableUserResponseDto>> disableUser(DisableUserRequestDto requestDto) async {
    return await safeApiCall(() => _apiService.disableUser(requestDto),
    );
  }
}
