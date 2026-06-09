// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignUpRequestDto _$SignUpRequestDtoFromJson(Map<String, dynamic> json) =>
    SignUpRequestDto(
      email: json['email'] as String,
      password: json['password'] as String,
      phone: json['phone'] as String,
      nickname: json['nickname'] as String,
      provider: json['provider'] as String,
      agreement: SignUpAgreementRequestDto.fromJson(
          json['agreement'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SignUpRequestDtoToJson(SignUpRequestDto instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'phone': instance.phone,
      'nickname': instance.nickname,
      'provider': instance.provider,
      'agreement': instance.agreement,
    };
