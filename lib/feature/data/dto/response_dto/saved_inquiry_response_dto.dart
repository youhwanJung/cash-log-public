
import 'package:cash_log_app/feature/data/dto/response_dto/inquiry_image_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'saved_inquiry_response_dto.g.dart';

@JsonSerializable()
class SavedInquiryResponseDto {
  final int id;
  final String title;
  final String content;
  final List<InquiryImageResponseDto>? inquiryImages;
  final String? answer;
  final String? status;
  final String createdAt;
  final String? answeredAt;


  SavedInquiryResponseDto({
    required this.id,
    required this.title,
    required this.content,
    this.inquiryImages,
    this.answer,
    this.status,
    required this.createdAt,
    this.answeredAt
  });

  factory SavedInquiryResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SavedInquiryResponseDtoFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SavedInquiryResponseDtoToJson(this);
}
