import 'package:json_annotation/json_annotation.dart';

part 'rect_request_dto.g.dart';

@JsonSerializable()
class RectRequestDto {
  final double left;
  final double top;
  final double right;
  final double bottom;

  RectRequestDto({
    required this.left,
    required this.top,
    required this.right,
    required this.bottom,
  });

  factory RectRequestDto.fromJson(Map<String, dynamic> json) =>
      _$RectRequestDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$RectRequestDtoToJson(this);
}
