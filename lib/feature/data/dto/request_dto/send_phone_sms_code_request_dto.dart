import 'package:json_annotation/json_annotation.dart';

part 'send_phone_sms_code_request_dto.g.dart';


@JsonSerializable()
class SendPhoneSmsCodeRequestDto {
  final String phoneNumber;

  SendPhoneSmsCodeRequestDto({
    required this.phoneNumber,
  });

  factory SendPhoneSmsCodeRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SendPhoneSmsCodeRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SendPhoneSmsCodeRequestDtoToJson(this);
}