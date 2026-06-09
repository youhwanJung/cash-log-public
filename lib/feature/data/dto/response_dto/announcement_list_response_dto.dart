
import 'package:json_annotation/json_annotation.dart';

part 'announcement_list_response_dto.g.dart';

@JsonSerializable()
class AnnouncementListResponseDto {
  final int noticeId;
  final String title;
  final String createdAt;

  AnnouncementListResponseDto({
    required this.noticeId,
    required this.title,
    required this.createdAt,
  });

  factory AnnouncementListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AnnouncementListResponseDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AnnouncementListResponseDtoToJson(this);
}
