
import 'package:json_annotation/json_annotation.dart';

part 'find_email_response_dto.g.dart';

@JsonSerializable()
class FindEmailResponseDto {
  final String email;
  final String nickname;

  FindEmailResponseDto({
    required this.email,
    required this.nickname,
  });

  factory FindEmailResponseDto.fromJson(Map<String, dynamic> json) =>
      _$FindEmailResponseDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$FindEmailResponseDtoToJson(this);
}
