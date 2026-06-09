import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_agreement_request_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'sign_up_request_dto.g.dart';


@JsonSerializable()
class SignUpRequestDto {
  final String email;
  final String password;
  final String phone;
  final String nickname;
  final String provider;
  final SignUpAgreementRequestDto agreement;

  SignUpRequestDto({
    required this.email,
    required this.password,
    required this.phone,
    required this.nickname,
    required this.provider,
    required this.agreement,
  });

  factory SignUpRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SignUpRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpRequestDtoToJson(this);
}