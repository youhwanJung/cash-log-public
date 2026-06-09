import 'package:json_annotation/json_annotation.dart';

part 'sign_up_response_dto.g.dart';

@JsonSerializable()
class SignUpResponseDto {
  final String? uuid;
  final String? nickname;
  final String? role;
  final String? status;
  final String? createdAt;

  SignUpResponseDto({
    this.uuid,
    this.nickname,
    this.role,
    this.status,
    this.createdAt,
  });

  factory SignUpResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SignUpResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpResponseDtoToJson(this);
}