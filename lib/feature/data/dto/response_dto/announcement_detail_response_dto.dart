
import 'package:json_annotation/json_annotation.dart';

part 'announcement_detail_response_dto.g.dart';

@JsonSerializable()
class AnnouncementDetailResponseDto {
  final noticeId;
  final title;
  final content;
  final createdAt;

  AnnouncementDetailResponseDto({
    required this.noticeId,
    required this.title,
    required this.content,
    required this.createdAt,
  });

  factory AnnouncementDetailResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AnnouncementDetailResponseDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AnnouncementDetailResponseDtoToJson(this);
}
