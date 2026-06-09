
import 'package:json_annotation/json_annotation.dart';

part 'inquiry_item_response_dto.g.dart';

@JsonSerializable()
class InquiryItemResponseDto {
  final int id;
  final String title;
  final String status;
  final String createdAt;

  InquiryItemResponseDto({
    required this.id,
    required this.title,
    required this.status,
    required this.createdAt,
  });

  factory InquiryItemResponseDto.fromJson(Map<String, dynamic> json) =>
      _$InquiryItemResponseDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$InquiryItemResponseDtoToJson(this);
}
