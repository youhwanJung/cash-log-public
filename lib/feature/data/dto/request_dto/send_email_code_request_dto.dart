import 'package:json_annotation/json_annotation.dart';

part 'send_email_code_request_dto.g.dart';


@JsonSerializable()
class SendEmailCodeRequestDto {
  final String email;

  SendEmailCodeRequestDto({
    required this.email,
  });

  factory SendEmailCodeRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SendEmailCodeRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SendEmailCodeRequestDtoToJson(this);
}