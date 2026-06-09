
import 'package:json_annotation/json_annotation.dart';

part 'inquiry_request_dto.g.dart';

@JsonSerializable()
class InquiryRequestDto {
  final String title;
  final String content;


  InquiryRequestDto({
    required this.title,
    required this.content,
  });

  factory InquiryRequestDto.fromJson(Map<String, dynamic> json) =>
      _$InquiryRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$InquiryRequestDtoToJson(this);
}