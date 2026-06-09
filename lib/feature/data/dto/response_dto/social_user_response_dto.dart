import 'package:json_annotation/json_annotation.dart';

part 'social_user_response_dto.g.dart';

@JsonSerializable()
class SocialUserResponseDto {
  final String? provider;
  final String? providerId;
  final String? email;
  final String? nickname;
  final String? phoneNumber;

  SocialUserResponseDto({
    this.provider,
    this.providerId,
    this.email,
    this.nickname,
    this.phoneNumber
  });

  factory SocialUserResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SocialUserResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SocialUserResponseDtoToJson(this);
}
