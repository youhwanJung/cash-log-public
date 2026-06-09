import 'package:json_annotation/json_annotation.dart';

part 'edit_my_info_dto.g.dart';


@JsonSerializable()
class EditMyInfoDto {
  final String? nickname;
  final String? email;
  final String? phoneNumber;

  EditMyInfoDto({
    this.nickname,
    this.email,
    this.phoneNumber,
  });

  factory EditMyInfoDto.fromJson(Map<String, dynamic> json) =>
      _$EditMyInfoDtoFromJson(json);

  Map<String, dynamic> toJson() => _$EditMyInfoDtoToJson(this);
}