
import 'dart:convert';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/login_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_agreement_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_request_dto.dart';
import 'package:cash_log_app/feature/domain/model/signup_status.dart';
import 'package:cash_log_app/feature/domain/use_case/login_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/login_with_google_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/login_with_kakao_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/login_with_naver_use_case.dart';
import 'package:flutter/material.dart';
import 'package:flutter_naver_login/flutter_naver_login.dart';
import 'package:flutter_naver_login/interface/types/naver_login_status.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:http/http.dart' as http;

@injectable
class LoginViewModel extends ChangeNotifier {
  final LoginUseCase _loginUseCase;
  final LoginWithKakaoUseCase _loginWithKakaoUseCase;
  final LoginWithNaverUseCase _loginWithNaverUseCase;
  final LoginWithGoogleUseCase _loginWithGoogleUseCase;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  bool _isLoginLoading = false;
  bool get isLoginLoading => _isLoginLoading;

  bool _isKakaoLoginLoading = false;
  bool get isKakaoLoginLoading => _isKakaoLoginLoading;

  bool _isNaverLoginLoading = false;
  bool get isNaverLoginLoading => _isNaverLoginLoading;

  bool _isGoogleLoginLoading = false;
  bool get isGoogleLoginLoading => _isGoogleLoginLoading;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  LoginViewModel(
      this._loginUseCase,
      this._loginWithKakaoUseCase,
      this._loginWithGoogleUseCase,
      this._loginWithNaverUseCase,
  );

  String email = ''; // 이메일
  String password = ''; // 비밀번호

  /// 이메일 TextInput 값 변경.
  void onEmailChanged(String value) {
    email = value;
    notifyListeners();
  }

  /// 비밀번호 TextInput 값 변경.
  void onPasswordChanged(String value) {
    password = value;
    notifyListeners();
  }

  /// 로그인
  Future<bool> login() async {
    return await handleApi(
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

  Future<SignupStatus?> loginWithKakao() async {
    SignupStatus? status;
    await handleApi(
      request: () => _loginWithKakaoUseCase.execute(),
      onLoadingStart: () {
        _isKakaoLoginLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isKakaoLoginLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        status = SignupStatus(
          email: data.user?.email,
          phone: data.user?.phoneNumber,
          nickname: data.user?.nickname,
          isNewUser: data.isNewUser,
          provider: data.user?.provider,
          providerId: data.user?.providerId,
          agreement: SignUpAgreementRequestDto(
            agreedTos: false,
            agreedPrivacy: false,
            agreedThirdParty: false,
            agreedUniqueId: false,
          ),
        );
      },
      onError: (error) => _errorState = error,
    );
    return status;
  }

  Future<SignupStatus?> loginWithNaver() async {
    SignupStatus? status;
    await handleApi(
      request: () => _loginWithNaverUseCase.execute(),
      onLoadingStart: () {
        _isNaverLoginLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isNaverLoginLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        final rawPhone = data.user?.phoneNumber;
        final cleanPhone = rawPhone?.replaceAll('-', '');
        status = SignupStatus(
          email: data.user?.email,
          phone: cleanPhone,
          nickname: data.user?.nickname,
          provider: data.user?.provider,
          providerId: data.user?.providerId,
          isNewUser: data.isNewUser,
          agreement: SignUpAgreementRequestDto(
            agreedTos: false,
            agreedPrivacy: false,
            agreedThirdParty: false,
            agreedUniqueId: false,
          ),
        );
      },
      onError: (error) {
        _errorState = error;
      }
    );
    return status;
  }

  Future<SignupStatus?> loginWithGoogle() async {
    SignupStatus? status;
    await handleApi(
      request: () => _loginWithGoogleUseCase.execute(),
      onLoadingStart: () {
        _isGoogleLoginLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isGoogleLoginLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        status = SignupStatus(
          email: data.user?.email,
          phone: data.user?.phoneNumber,
          nickname: data.user?.nickname,
          provider: data.user?.provider,
          providerId: data.user?.providerId,
          isNewUser: data.isNewUser,
          agreement: SignUpAgreementRequestDto(
            agreedTos: false,
            agreedPrivacy: false,
            agreedThirdParty: false,
            agreedUniqueId: false,
          ),
        );
      },
      onError: (error) => _errorState = error,
    );
    return status;
  }

  Future<SignupStatus?> signupWithLocal() async {
    SignupStatus? status = SignupStatus(
      provider: SignupProviders.LOCAL.value,
      agreement: SignUpAgreementRequestDto(
        agreedTos: false,
        agreedPrivacy: false,
        agreedThirdParty: false,
        agreedUniqueId: false,
      ),
    );
    return status;
  }

  void clearErrorState() {
    _errorState = null;
  }
}
