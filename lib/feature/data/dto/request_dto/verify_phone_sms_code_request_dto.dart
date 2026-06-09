import 'package:json_annotation/json_annotation.dart';

part 'verify_phone_sms_code_request_dto.g.dart';


@JsonSerializable()
class VerifyPhoneSmsCodeRequestDto {
  final String target;
  final String code;

  VerifyPhoneSmsCodeRequestDto({
    required this.target,
    required this.code,
  });

  factory VerifyPhoneSmsCodeRequestDto.fromJson(Map<String, dynamic> json) =>
      _$VerifyPhoneSmsCodeRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyPhoneSmsCodeRequestDtoToJson(this);
}