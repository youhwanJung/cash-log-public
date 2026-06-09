import 'package:json_annotation/json_annotation.dart';

part 'settlement_image_response_dto.g.dart';

@JsonSerializable()
class SettlementImageResponseDto {
  final int imageId;
  final String imageUrl;
  final String createdDate;

  SettlementImageResponseDto({
    required this.imageId,
    required this.imageUrl,
    required this.createdDate,
  });

  factory SettlementImageResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SettlementImageResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SettlementImageResponseDtoToJson(this);
}
