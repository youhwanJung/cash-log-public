import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_agreement_request_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'social_login_request_dto.g.dart';


@JsonSerializable()
class SocialLoginRequestDto {
  final String socialProvider;
  final String accessToken;

  SocialLoginRequestDto({
    required this.socialProvider,
    required this.accessToken,
  });

  factory SocialLoginRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SocialLoginRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SocialLoginRequestDtoToJson(this);
}