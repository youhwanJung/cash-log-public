import 'package:json_annotation/json_annotation.dart';

part 'expense_image_response_dto.g.dart';

@JsonSerializable()
class ExpenseImageResponseDto {
  final int? imageId;
  final String? imageUrl;
  final String? createdDate;

  ExpenseImageResponseDto({
    this.imageId,
    this.imageUrl,
    this.createdDate,
  });

  factory ExpenseImageResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ExpenseImageResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ExpenseImageResponseDtoToJson(this);
}
