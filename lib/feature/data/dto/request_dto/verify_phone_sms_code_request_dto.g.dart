// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_phone_sms_code_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyPhoneSmsCodeRequestDto _$VerifyPhoneSmsCodeRequestDtoFromJson(
        Map<String, dynamic> json) =>
    VerifyPhoneSmsCodeRequestDto(
      target: json['target'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$VerifyPhoneSmsCodeRequestDtoToJson(
        VerifyPhoneSmsCodeRequestDto instance) =>
    <String, dynamic>{
      'target': instance.target,
      'code': instance.code,
    };
