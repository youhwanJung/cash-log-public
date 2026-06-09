import 'package:json_annotation/json_annotation.dart';

part 'sign_up_agreement_request_dto.g.dart';


@JsonSerializable()
class SignUpAgreementRequestDto {
  final bool agreedTos;
  final bool agreedPrivacy;
  final bool agreedThirdParty;
  final bool agreedUniqueId;

  SignUpAgreementRequestDto({
    required this.agreedTos,
    required this.agreedPrivacy,
    required this.agreedThirdParty,
    required this.agreedUniqueId,
  });

  factory SignUpAgreementRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SignUpAgreementRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpAgreementRequestDtoToJson(this);
}