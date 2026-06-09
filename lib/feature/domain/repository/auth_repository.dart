import 'package:cash_log_app/core/error/api_result.dart';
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

abstract class AuthRepository {
  Future<ApiResult<LoginResponseDto>> login(LoginRequestDto requestDto);
  Future<ApiResult<SignUpResponseDto>> signup(SignUpRequestDto requestDto);
  Future<ApiResult<SignUpResponseDto>> signupSocial(SignUpSocialRequestDto requestDto);
  Future<ApiResult<void>> refresh(RefreshRequestDto requestDto);
  Future<ApiResult<SendPhoneSmsCodeResponseDto>> sendPhoneSmsCode(SendPhoneSmsCodeRequestDto requestDto);
  Future<ApiResult<SendPhoneSmsCodeResponseDto>> verifyPhoneSmsCode(VerifyPhoneSmsCodeRequestDto requestDto);
  Future<ApiResult<SendPhoneSmsCodeResponseDto>> sendEmailCode(SendEmailCodeRequestDto requestDto);
  Future<ApiResult<SendPhoneSmsCodeResponseDto>> verifyEmailCode(VerifyPhoneSmsCodeRequestDto requestDto);
  Future<ApiResult<SocialLoginResponseDto>> loginWithKakao();
  Future<ApiResult<SocialLoginResponseDto>> loginWithNaver();
  Future<ApiResult<SocialLoginResponseDto>> loginWithGoogle();
  Future<ApiResult<UserResponseDto>> resetPassword(ResetPasswordRequestDto requestDto);
  Future<ApiResult<DisableUserResponseDto>> disableUser(DisableUserRequestDto requestDto);
}