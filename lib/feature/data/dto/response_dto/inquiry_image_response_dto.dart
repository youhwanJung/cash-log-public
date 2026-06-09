
import 'package:json_annotation/json_annotation.dart';

part 'inquiry_image_response_dto.g.dart';

@JsonSerializable()
class InquiryImageResponseDto {
  final int? imageId;
  final String? imageUrl;
  final String? createdDate;


  InquiryImageResponseDto({
    this.imageId,
    this.imageUrl,
    this.createdDate,
  });

  factory InquiryImageResponseDto.fromJson(Map<String, dynamic> json) =>
      _$InquiryImageResponseDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$InquiryImageResponseDtoToJson(this);
}
