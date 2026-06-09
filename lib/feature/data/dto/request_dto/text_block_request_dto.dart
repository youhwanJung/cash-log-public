import 'package:json_annotation/json_annotation.dart';
import 'rect_request_dto.dart';

part 'text_block_request_dto.g.dart';

@JsonSerializable()
class TextBlockRequestDto {
  final String text;
  final RectRequestDto rect;

  TextBlockRequestDto({
    required this.text,
    required this.rect,
  });

  factory TextBlockRequestDto.fromJson(Map<String, dynamic> json) =>
      _$TextBlockRequestDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$TextBlockRequestDtoToJson(this);
}
