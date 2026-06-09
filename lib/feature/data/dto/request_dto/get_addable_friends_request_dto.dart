import 'package:json_annotation/json_annotation.dart';

part 'get_addable_friends_request_dto.g.dart';


@JsonSerializable()
class GetAddableFriendsRequestDto {
  final String? nickname;
  final List<String>? phoneLast4;
  final int? page;
  final int? size;

  GetAddableFriendsRequestDto({
    this.nickname,
    this.phoneLast4,
    this.page,
    this.size,
  });

  factory GetAddableFriendsRequestDto.fromJson(Map<String, dynamic> json) =>
      _$GetAddableFriendsRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$GetAddableFriendsRequestDtoToJson(this);
}