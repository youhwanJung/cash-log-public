// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_social_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignUpSocialRequestDto _$SignUpSocialRequestDtoFromJson(
        Map<String, dynamic> json) =>
    SignUpSocialRequestDto(
      email: json['email'] as String,
      phone: json['phone'] as String,
      nickname: json['nickname'] as String,
      provider: json['provider'] as String,
      providerUserId: json['providerUserId'] as String,
      agreement: SignUpAgreementRequestDto.fromJson(
          json['agreement'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SignUpSocialRequestDtoToJson(
        SignUpSocialRequestDto instance) =>
    <String, dynamic>{
      'email': instance.email,
      'phone': instance.phone,
      'nickname': instance.nickname,
      'provider': instance.provider,
      'providerUserId': instance.providerUserId,
      'agreement': instance.agreement,
    };
