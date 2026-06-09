import 'package:json_annotation/json_annotation.dart';

part 'disable_user_request_dto.g.dart';


@JsonSerializable()
class DisableUserRequestDto {
  final String? reason;

  DisableUserRequestDto({
    this.reason,
  });

  factory DisableUserRequestDto.fromJson(Map<String, dynamic> json) =>
      _$DisableUserRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DisableUserRequestDtoToJson(this);
}