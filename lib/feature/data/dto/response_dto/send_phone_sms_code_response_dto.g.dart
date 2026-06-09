// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_phone_sms_code_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SendPhoneSmsCodeResponseDto _$SendPhoneSmsCodeResponseDtoFromJson(
        Map<String, dynamic> json) =>
    SendPhoneSmsCodeResponseDto(
      target: json['target'] as String,
      isVerified: json['isVerified'] as bool,
      expiresAt: json['expiresAt'] as String,
      developCode: json['developCode'] as String?,
    );

Map<String, dynamic> _$SendPhoneSmsCodeResponseDtoToJson(
        SendPhoneSmsCodeResponseDto instance) =>
    <String, dynamic>{
      'target': instance.target,
      'isVerified': instance.isVerified,
      'expiresAt': instance.expiresAt,
      'developCode': instance.developCode,
    };
