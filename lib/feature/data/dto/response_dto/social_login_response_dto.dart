import 'package:cash_log_app/feature/data/dto/response_dto/social_user_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'social_login_response_dto.g.dart';

@JsonSerializable()
class SocialLoginResponseDto {
  final String? accessToken;
  final String? refreshToken;
  final int? accessTokenExpiresIn;
  final int? refreshTokenExpiresIn;
  final String? tokenType;
  final SocialUserResponseDto? user;
  final bool isNewUser;

  SocialLoginResponseDto({
    this.accessToken,
    this.refreshToken,
    this.accessTokenExpiresIn,
    this.refreshTokenExpiresIn,
    this.tokenType,
    this.user,
    required this.isNewUser,
  });

  factory SocialLoginResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SocialLoginResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SocialLoginResponseDtoToJson(this);
}
