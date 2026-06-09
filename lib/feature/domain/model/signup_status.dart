import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_agreement_request_dto.dart';

enum SignupProviders {
  KAKAO,
  NAVER,
  GOOGLE,
  LOCAL;

  String get value {
    switch (this) {
      case SignupProviders.KAKAO:
        return 'KAKAO';
      case SignupProviders.NAVER:
        return 'NAVER';
      case SignupProviders.GOOGLE:
        return 'GOOGLE';
      case SignupProviders.LOCAL:
        return 'LOCAL';
    }
  }

  static SignupProviders fromString(String value) {
    switch (value.toUpperCase()) {
      case 'KAKAO':
        return SignupProviders.KAKAO;
      case 'NAVER':
        return SignupProviders.NAVER;
      case 'GOOGLE':
        return SignupProviders.GOOGLE;
      case 'LOCAL':
        return SignupProviders.LOCAL;
      default:
        throw ArgumentError('Unknown provider: $value');
    }
  }
}

class SignupStatus {
  final String? email;
  final String? phone;
  final String? nickname;
  final String? provider;
  final String? providerId;
  final SignUpAgreementRequestDto? agreement;
  final bool? isNewUser;
  final String? password;

  SignupStatus({
    this.email,
    this.phone,
    this.nickname,
    this.provider,
    this.agreement,
    this.isNewUser,
    this.providerId,
    this.password,
  });

  SignupStatus copyWith({
    String? email,
    String? phone,
    String? nickname,
    String? provider,
    String? providerId,
    SignUpAgreementRequestDto? agreement,
    bool? isNewUser,
    String? password,
  }) {
    return SignupStatus(
      email: email ?? this.email,
      phone: phone ?? this.phone,
      nickname: nickname ?? this.nickname,
      provider: provider ?? this.provider,
      providerId: providerId ?? this.providerId,
      agreement: agreement ?? this.agreement,
      isNewUser: isNewUser ?? this.isNewUser,
      password: password ?? this.password,
    );
  }
}