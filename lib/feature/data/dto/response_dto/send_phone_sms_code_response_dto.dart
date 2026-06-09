import 'package:json_annotation/json_annotation.dart';

part 'send_phone_sms_code_response_dto.g.dart';

@JsonSerializable()
class SendPhoneSmsCodeResponseDto {
  final String target;
  final bool isVerified;
  final String expiresAt;
  final String? developCode;

  SendPhoneSmsCodeResponseDto({
    required this.target,
    required this.isVerified,
    required this.expiresAt,
    this.developCode,
  });

  factory SendPhoneSmsCodeResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SendPhoneSmsCodeResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SendPhoneSmsCodeResponseDtoToJson(this);
}
