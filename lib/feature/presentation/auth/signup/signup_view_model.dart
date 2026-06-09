import 'dart:math';

import 'package:cash_log_app/core/common_widget/selection/app_all_check.dart';
import 'package:cash_log_app/core/common_widget/selection/app_check_box.dart';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/login_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/reset_password_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_email_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_phone_sms_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_agreement_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_social_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/verify_phone_sms_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/find_email_response_dto.dart';
import 'package:cash_log_app/feature/domain/model/signup_status.dart';
import 'package:cash_log_app/feature/domain/use_case/find_email_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/login_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/login_with_google_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/login_with_kakao_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/login_with_naver_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/reset_password_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/send_email_code_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/send_phone_sms_code_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/sign_up_social_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/sign_up_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/verify_email_code_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/verify_phone_sms_code_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignupViewModel extends ChangeNotifier {

  final SignUpUseCase _signUpUseCase;
  final LoginUseCase _loginUseCase;
  final SendPhoneSmsCodeUseCase _sendPhoneSmsCodeUseCase;
  final VerifyPhoneSmsCodeUseCase _verifyPhoneSmsCodeUseCase;
  final SendEmailCodeUseCase _sendEmailCodeUseCase;
  final VerifyEmailCodeUseCase _verifyEmailCodeUseCase;
  final SignUpSocialUseCase _signUpSocialUseCase;
  final LoginWithKakaoUseCase _loginWithKakaoUseCase;
  final LoginWithNaverUseCase _loginWithNaverUseCase;
  final LoginWithGoogleUseCase _loginWithGoogleUseCase;
  final FindEmailUseCase _findEmailUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;

  final List<String> carriers = [
    'SKT',
    'KT',
    'LG U+',
    '알뜰폰',
  ];

  String? developCode = ''; // 테스트 인증코드

  String verificationCode = ''; // 인증번호
  String emailVerificationCode = ''; // 이메일 인증번호
  String phone = ''; //휴대전화 번호
  String password = ''; // 비밀번호
  String passwordConfirm = ''; // 비밀번호 확인
  String nickname = ''; // 닉네임
  String email = ''; // 이메일
  String? selectedCarrier; // 통신사
  List<bool> termsAgreed = [false, false, false, false]; // 개별 약관 동의 상태

  bool _isLocalSignUpLoading = false; // 회원가입 요청 로딩 상태
  bool get isLocalSignUpLoading => _isLocalSignUpLoading;

  bool _isLoginLoading = false; //로그인 요청 로딩 상태
  bool get isLoginLoading => _isLoginLoading;

  bool _isSendPhoneSmsLoading = false; //sms 발송 로딩
  bool get isSendPhoneSmsLoading => _isSendPhoneSmsLoading;

  bool _isSendEmailLoading = false; //sms 발송 로딩
  bool get isSendEmailLoading => _isSendEmailLoading;

  bool _isFindEmailLoading = false; //이메일찾기
  bool get isFindEmailLoading => _isFindEmailLoading;

  bool _isResetPasswordLoading = false; //비밀번호 찾기 로딩
  bool get isResetPasswordLoading => _isResetPasswordLoading;

  bool _isVerifyPhoneSmsLoading = false; //sms 발송 로딩
  bool get isVerifyPhoneSmsLoading => _isSendPhoneSmsLoading;

  bool _isVerifyEmailSmsLoading = false; //sms 발송 로딩
  bool get isVerifyEmailSmsLoading => _isVerifyEmailSmsLoading;

  bool _isVerificationRequested = false; //휴대폰 번호 인증요청 상태
  bool get isVerificationRequested => _isVerificationRequested;

  bool _isEmailVerificationRequested = false; //이메일 인증요청 상태
  bool get isEmailVerificationRequested => _isEmailVerificationRequested;

  bool _isVerificationCodeRequested = false; //인증요청 성공, 실패 상태
  bool get isVerificationCodeRequested => _isVerificationCodeRequested;

  bool _isEmailVerificationCodeRequested = false; //인증요청 성공, 실패 상태
  bool get isEmailVerificationCodeRequested => _isEmailVerificationCodeRequested;

  String? _phoneVerificationError;
  String? get phoneVerificationError => _phoneVerificationError;

  String? _emailVerificationError;
  String? get emailVerificationError => _emailVerificationError;

  bool _isSocialSignUpLoading = false;
  bool get isSocialSignUpLoading => _isSocialSignUpLoading;

  SignupStatus? _signupStatus;
  SignupStatus? get signupStatus => _signupStatus;

  bool get isPhoneValid => RegExp(r'^010[0-9]{8}$').hasMatch(phone); // 휴대전화 번호 유효성 검사 (010으로 시작하는 11자리)
  bool get isEmailValid => RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email); // 이메일 유효성 검사
  bool get isLengthValid => password.length >= 8 && password.length <= 16; //길이검사
  bool get isLetterValid => password.contains(RegExp(r'[a-zA-Z]')); // 대문자소문자 검사
  bool get isNumberValid => password.contains(RegExp(r'[0-9]')); // 숫자 포함 검사
  bool get isSpecialValid => password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]')); // 특수문자 검사
  bool get isPasswordValid => isLengthValid && isLetterValid && isNumberValid && isSpecialValid; // 모든 검사 통과 플래그
  bool get isPasswordConfirmValid => password == passwordConfirm && passwordConfirm.isNotEmpty; // 비밀번호 확인 일치 플래그
  bool get isNicknameLengthValid => nickname.length >= 2 && nickname.length <= 10; // 닉네임 길이 검사
  bool get isAllTermsAgreed => termsAgreed.every((e) => e); // 전체 동의 여부
  bool get isRequiredTermsAgreed => termsAgreed.every((e) => e);   // 필수 약관 모두 동의 여부 (버튼 활성화 조건)
  bool get isVerificationCodeValid => verificationCode.length == 6 && RegExp(r'^[0-9]+$').hasMatch(verificationCode); // 인증번호 유효성 검사 (6자리 숫자)
  bool get isEmailVerificationCodeValid => emailVerificationCode.length == 6 && RegExp(r'^[0-9]+$').hasMatch(emailVerificationCode); // 이메일 인증번호 유효성 검사 (6자리 숫자)

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  SignupViewModel(
      this._signUpUseCase,
      this._loginUseCase,
      this._sendPhoneSmsCodeUseCase,
      this._verifyPhoneSmsCodeUseCase,
      this._sendEmailCodeUseCase,
      this._verifyEmailCodeUseCase,
      this._signUpSocialUseCase,
      this._loginWithNaverUseCase,
      this._loginWithGoogleUseCase,
      this._loginWithKakaoUseCase,
      this._findEmailUseCase,
      this._resetPasswordUseCase,
  );

  void setSignupStatus(SignupStatus status) {
    _signupStatus = status;
    notifyListeners();
  }

  /// 인증번호 TextInput 값 변경.
  void onVerificationCodeChanged(String value) {
    verificationCode = value;
    notifyListeners();
  }

  /// 이메일 인증번호 TextInput 값 변경.
  void onEmailVerificationCodeChanged(String value) {
    emailVerificationCode = value;
    notifyListeners();
  }

  /// 휴대폰 번호 인증 요청 상태 변경.
  void requestVerification() {
    _isVerificationRequested = true;
    notifyListeners();
  }

  /// 이메일 인증 요청 상태 변경
  void requestEmailVerification() {
    _isEmailVerificationRequested = true;
    notifyListeners();
  }

  /// 인증코드 확인 성공 실패 상태 변경.
  void requestVerificationCode() {
    _isVerificationCodeRequested = true;
    notifyListeners();
  }

  /// 이메일 인증코드 확인 성공 실패 상태 변경.
  void requestEmailVerificationCode() {
    _isEmailVerificationCodeRequested = true;
    notifyListeners();
  }

  /// 개별 약관 동의 상태 변경.
  void onTermChanged(int index, AppCheckboxState state) {
    termsAgreed[index] = state == AppCheckboxState.selected;
    notifyListeners();
  }

  /// 전체 약관 동의 상태 변경.
  void onAllTermChanged(AppAllCheckState state) {
    final isSelected = state == AppAllCheckState.selected;
    termsAgreed = List.filled(termsAgreed.length, isSelected);
    notifyListeners();
  }

  /// 약관 동의 정보 전부 리셋.
  void resetTermsInfo() {
    termsAgreed = List.filled(termsAgreed.length, false);
    notifyListeners();
  }

  /// 비밀번호 TextInput 값 변경.
  void onPasswordChanged(String value) {
    password = value;
    // 유효성 깨지면 확인 비밀번호 초기화
    if (!isPasswordValid) {
      passwordConfirm = '';
    }
    notifyListeners();
  }

  /// 휴대전화 번호 TextInput 값 변경
  void onPhoneChanged(String value) {
    phone = value.replaceAll('-', '');
    notifyListeners();
  }

  /// 비밀번호 확인 TextInput 값 변경.
  void onPasswordConfirmChanged(String value) {
    passwordConfirm = value;
    notifyListeners();
  }

  /// 비밀번호 정보 전부 리셋.
  void resetPasswordInfo() {
    password = '';
    passwordConfirm = '';
    notifyListeners();
  }

  /// 닉네임 TextInput 값 변경.
  void onNicknameChanged(String value) {
    nickname = value;
    notifyListeners();
  }

  /// 비밀번호 정보 전부 리셋.
  void resetNicknameInfo() {
    nickname = '';
    notifyListeners();
  }

  /// 이메일 TextInput 값 변경.
  void onEmailChanged(String value) {
    email = value;
    notifyListeners();
  }

  /// 통신사 선택.
  void onCarrierSelected(String value) {
    selectedCarrier = value;
    notifyListeners();
  }

  /// SNS 없이 회원가입.
  Future<bool> signUpLocal() async {
    return handleApi(
      request: () => _signUpUseCase.execute(SignUpRequestDto(
        email: _signupStatus?.email ?? email,
        password: _signupStatus?.password ?? password,
        phone: _signupStatus?.phone ?? phone,
        nickname: _signupStatus?.nickname ?? nickname,
        provider: _signupStatus?.provider ?? 'LOCAL',
        agreement: SignUpAgreementRequestDto(
          agreedTos: _signupStatus?.agreement?.agreedTos ?? termsAgreed[0],
          agreedPrivacy: _signupStatus?.agreement?.agreedPrivacy ?? termsAgreed[1],
          agreedThirdParty: _signupStatus?.agreement?.agreedThirdParty ?? termsAgreed[2],
          agreedUniqueId: _signupStatus?.agreement?.agreedUniqueId ?? termsAgreed[3],
        ),
      )),
      onLoadingStart: () {
        _isLocalSignUpLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isLocalSignUpLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {},
      onError: (error) => _errorState = error,
    );
  }

  /// SNS로 회원가입.
  Future<bool> signUpSocial() async {

    if (_signupStatus?.email == null ||
        _signupStatus?.phone == null ||
        _signupStatus?.nickname == null ||
        _signupStatus?.provider == null ||
        _signupStatus?.providerId == null ||
        _signupStatus?.agreement == null) {
      return false;
    }

    return handleApi(
      request: () => _signUpSocialUseCase.execute(SignUpSocialRequestDto(
        email: _signupStatus?.email ?? email,
        phone: _signupStatus?.phone ?? phone,
        nickname: _signupStatus?.nickname ?? nickname,
        provider: _signupStatus?.provider ?? 'LOCAL',
        providerUserId: _signupStatus?.providerId ?? "",
        agreement: SignUpAgreementRequestDto(
          agreedTos: _signupStatus?.agreement?.agreedTos ?? termsAgreed[0],
          agreedPrivacy: _signupStatus?.agreement?.agreedPrivacy ?? termsAgreed[1],
          agreedThirdParty: _signupStatus?.agreement?.agreedThirdParty ?? termsAgreed[2],
          agreedUniqueId: _signupStatus?.agreement?.agreedUniqueId ?? termsAgreed[3],
        ),
      )),
      onLoadingStart: () {
        _isSocialSignUpLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isSocialSignUpLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {},
      onError: (error) => _errorState = error,
    );
  }

  /// 휴대폰 인증 정보 전부 리셋.
  void resetPhoneInfo() {
    phone = '';
    selectedCarrier = null;
    verificationCode = '';
    _isVerificationRequested = false;
    _isVerificationCodeRequested = false;
    _phoneVerificationError = null;
    notifyListeners();
  }

  /// 이메일 정보 전부 리셋.
  void resetEmailInfo() {
    email = '';
    emailVerificationCode = '';
    _isEmailVerificationRequested = false;
    _isEmailVerificationCodeRequested = false;
    _emailVerificationError = null;
    notifyListeners();
  }

  /// 로그인
  Future<bool> login() async {
    return handleApi(
      request: () => _loginUseCase.execute(LoginRequestDto(
        email: email,
        password: password,
      )),
      onLoadingStart: () {
        _isLoginLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isLoginLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {

      },
      onError: (error) => _errorState = error,
    );
  }

  /// 인증코드 전송
  Future<bool> sendPhoneSmsCode() async {
    return handleApi(
      request: () => _sendPhoneSmsCodeUseCase.execute(SendPhoneSmsCodeRequestDto(
        phoneNumber: phone,
      )),
      onLoadingStart: () {
        _isSendPhoneSmsLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isSendPhoneSmsLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        developCode = data?.developCode;
        _isVerificationRequested = true;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 인증코드 검증
  Future<bool> verifyPhoneSmsCode() async {
    return handleApi(
      request: () => _verifyPhoneSmsCodeUseCase.execute(VerifyPhoneSmsCodeRequestDto(
        //todo 나중에 실제 코드로 변경해야됨
        code: developCode!,
        target: phone,
      )),
      onLoadingStart: () {
        _isVerifyPhoneSmsLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isVerifyPhoneSmsLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        _phoneVerificationError = null;
        _isVerificationCodeRequested = true;
        _errorState = null;
        notifyListeners();
      },
      onError: (error) {
        _phoneVerificationError = error.message;
        _errorState = null;
        notifyListeners();
      }
    );
  }

  /// 이메일 인증코드 전송
  Future<bool> sendEmailCode() async {
    return handleApi(
      request: () => _sendEmailCodeUseCase.execute(SendEmailCodeRequestDto(
        email: email,
      )),
      onLoadingStart: () {
        _isSendEmailLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isSendEmailLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        developCode = data?.developCode;
        _isEmailVerificationRequested = true;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 이메일 인증코드 전송
  Future<FindEmailResponseDto?> findEmail() async {
    FindEmailResponseDto? dto;
    await handleApi(
      request: () => _findEmailUseCase.execute(phone),
      onLoadingStart: () {
        _isFindEmailLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isFindEmailLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        dto = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
    return dto;
  }


  /// 이메일 인증코드 전송
  Future<bool> resetPassword() async {
    if(email == null) {
      print("왓?");
    }
    return await handleApi(
      request: () => _resetPasswordUseCase.execute(
        ResetPasswordRequestDto(
            email: email,
            phoneNumber: phone,
            newPassword: password
        )
      ),
      onLoadingStart: () {
        _isResetPasswordLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isResetPasswordLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 이메일 인증코드 검증
  Future<bool> verifyEmailCode() async {
    return handleApi(
        request: () => _verifyEmailCodeUseCase.execute(VerifyPhoneSmsCodeRequestDto(
          code: emailVerificationCode,
          target: email,
        )),
        onLoadingStart: () {
          _isVerifyEmailSmsLoading = true;
          _errorState = null;
          notifyListeners();
        },
        onLoadingEnd: () {
          _isVerifyEmailSmsLoading = false;
          notifyListeners();
        },
        onSuccess: (data) async {
          _emailVerificationError = null;
          _isEmailVerificationCodeRequested = true;
          _errorState = null;
          notifyListeners();
        },
        onError: (error) {
          _emailVerificationError = error.message;
          _errorState = null;
          notifyListeners();
        }
    );
  }

  void updateAgreement() {
    _signupStatus = _signupStatus?.copyWith(
      agreement: SignUpAgreementRequestDto(
        agreedTos: termsAgreed[0],
        agreedPrivacy: termsAgreed[1],
        agreedThirdParty: termsAgreed[2],
        agreedUniqueId: termsAgreed[3],
      ),
    );
    notifyListeners();
  }

  void updateEmail() {
    _signupStatus = _signupStatus?.copyWith(
      email: email,
    );
    notifyListeners();
  }

  void updatePhone() {
    _signupStatus = _signupStatus?.copyWith(
      phone: phone,
    );
    notifyListeners();
  }

  void updatePassword() {
    _signupStatus = _signupStatus?.copyWith(
      password: password,
    );
    notifyListeners();
  }

  void updateNickname() {
    _signupStatus = _signupStatus?.copyWith(
      nickname: nickname,
    );
    notifyListeners();
  }
  Future<bool> loginWithKakao() async {
    return await handleApi(
      request: () => _loginWithKakaoUseCase.execute(),
      onLoadingStart: () {
        _isLoginLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isLoginLoading = true;
        notifyListeners();
      },
      onSuccess: (data) async {

      },
      onError: (error) => _errorState = error,
    );
  }

  Future<bool> loginWithNaver() async {
    return await handleApi(
        request: () => _loginWithNaverUseCase.execute(),
        onLoadingStart: () {
          _isLoginLoading = true;
          _errorState = null;
          notifyListeners();
        },
        onLoadingEnd: () {
          _isLoginLoading = true;
          notifyListeners();
        },
        onSuccess: (data) async {
        },
        onError: (error) {
          _errorState = error;
        }
    );
  }

  Future<bool> loginWithGoogle() async {
    return handleApi(
      request: () => _loginWithGoogleUseCase.execute(),
      onLoadingStart: () {
        _isLoginLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isLoginLoading = true;
        notifyListeners();
      },
      onSuccess: (data) async {

      },
      onError: (error) => _errorState = error,
    );
  }

  void clearErrorState() {
    _errorState = null;
  }
}
