import 'dart:io';

import 'package:camera/camera.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/edit_my_info_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/edit_my_info_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_phone_sms_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/verify_phone_sms_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/use_case/edit_my_info_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_my_info_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/send_phone_sms_code_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/verify_phone_sms_code_use_case.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

@injectable
class EditMyInfoViewModel extends ChangeNotifier {
  final SendPhoneSmsCodeUseCase _sendPhoneSmsCodeUseCase;
  final VerifyPhoneSmsCodeUseCase _verifyPhoneSmsCodeUseCase;
  final GetMyInfoUseCase _getMeUseCase;
  final EditMyInfoUseCase _editMyInfoUseCase;

  EditMyInfoViewModel(
      this._sendPhoneSmsCodeUseCase,
      this._verifyPhoneSmsCodeUseCase,
      this._getMeUseCase,
      this._editMyInfoUseCase,
  );

  String nickname = ''; // 닉네임
  String phone = ''; // 전화번호
  String email = '';
  String? imageUrl;
  String? developCode = ''; // 테스트 인증코드
  String verificationCode = ''; // 인증번호
  String _initialNickname = ''; // 초기 닉네임
  String _initialPhone = ''; // 초기 휴대폰 이름
  final ImagePicker _picker = ImagePicker();

  bool _isVerificationRequested = false; //휴대폰 번호 인증요청 상태
  bool get isVerificationRequested => _isVerificationRequested;

  bool _isSendPhoneSmsLoading = false; //sms 발송 로딩
  bool get isSendPhoneSmsLoading => _isSendPhoneSmsLoading;

  bool _isVerificationCodeRequested = false; //인증요청 성공, 실패 상태
  bool get isVerificationCodeRequested => _isVerificationCodeRequested;

  bool _isEditMyInfoLoading = false; //정보 수정 로딩
  bool get isEditMyInfoLoading => _isEditMyInfoLoading;

  bool _isVerifyPhoneSmsLoading = false; //sms 발송 로딩
  bool get isVerifyPhoneSmsLoading => _isSendPhoneSmsLoading;

  String? _phoneVerificationError;
  String? get phoneVerificationError => _phoneVerificationError;

  File? _pickedImage;
  File? get pickedImage => _pickedImage;

  UserResponseDto? _userInfo;
  UserResponseDto? get userInfo => _userInfo;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  bool get isPhoneValid => RegExp(r'^010[0-9]{8}$').hasMatch(phone); // 휴대전화 번호 유효성 검사 (010으로 시작하는 11자리)
  bool get isVerificationCodeValid => verificationCode.length == 6 && RegExp(r'^[0-9]+$').hasMatch(verificationCode); // 인증번호 유효성 검사 (6자리 숫자)
  bool get isChanged =>
      nickname != _initialNickname ||
          (phone != _initialPhone && _isVerificationCodeRequested) ||
          _pickedImage != null;
  bool get isPhoneChanged => phone != _initialPhone; //휴대폰 변경 여부 체크
  bool get canSubmit => isChanged && (!isPhoneChanged || _isVerificationCodeRequested);


  @override
  void dispose() {
    super.dispose();
  }

  void clearErrorState() {
    _errorState = null;
  }

  /// 휴대전화 번호 TextInput 값 변경
  void onPhoneChanged(String value) {
    phone = value.replaceAll('-', '');
    notifyListeners();
  }

  /// 닉네임 TextInput 값 변경.
  void onNicknameChanged(String value) {
    nickname = value;
    notifyListeners();
  }

  /// 인증번호 TextInput 값 변경.
  void onVerificationCodeChanged(String value) {
    verificationCode = value;
    notifyListeners();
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

  /// 내 정보 가져오기.
  Future<bool> getMyInfo() async {
    return handleApi(
      request: () => _getMeUseCase.execute(),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        _userInfo = data;
        _initialNickname = data?.nickname ?? '';
        _initialPhone = data?.phone ?? '';
        email = data?.email ?? '';
        imageUrl = data?.profileImage;
        nickname = _initialNickname;
        phone = _initialPhone;
        await SecureStorage.saveUserInfo(data);
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<void> pickImageFromGallery() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;
    _pickedImage = File(picked.path);
    notifyListeners();
  }

  /// 내정보 수정하기
  Future<bool> editMyInfo() async {
    final image = _pickedImage != null
        ? await MultipartFile.fromFile(_pickedImage!.path)
        : null;

    return handleApi(
      request: () => _editMyInfoUseCase.execute(EditMyInfoRequestDto(
        profile: EditMyInfoDto(
          nickname: nickname != _initialNickname ? nickname : null,
          phoneNumber: phone != _initialPhone ? phone : null,
        ),
        image: image,
      )),
      onLoadingStart: () {
        _isEditMyInfoLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isEditMyInfoLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        await getMyInfo();
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }
}