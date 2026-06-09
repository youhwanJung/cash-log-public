import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_agreement_request_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'sign_up_social_request_dto.g.dart';


@JsonSerializable()
class SignUpSocialRequestDto {
  final String email;
  final String phone;
  final String nickname;
  final String provider;
  final String providerUserId;
  final SignUpAgreementRequestDto agreement;

  SignUpSocialRequestDto({
    required this.email,
    required this.phone,
    required this.nickname,
    required this.provider,
    required this.providerUserId,
    required this.agreement,
  });

  factory SignUpSocialRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SignUpSocialRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpSocialRequestDtoToJson(this);
}