// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_agreement_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignUpAgreementRequestDto _$SignUpAgreementRequestDtoFromJson(
        Map<String, dynamic> json) =>
    SignUpAgreementRequestDto(
      agreedTos: json['agreedTos'] as bool,
      agreedPrivacy: json['agreedPrivacy'] as bool,
      agreedThirdParty: json['agreedThirdParty'] as bool,
      agreedUniqueId: json['agreedUniqueId'] as bool,
    );

Map<String, dynamic> _$SignUpAgreementRequestDtoToJson(
        SignUpAgreementRequestDto instance) =>
    <String, dynamic>{
      'agreedTos': instance.agreedTos,
      'agreedPrivacy': instance.agreedPrivacy,
      'agreedThirdParty': instance.agreedThirdParty,
      'agreedUniqueId': instance.agreedUniqueId,
    };
