import 'package:cash_log_app/feature/data/dto/response_dto/settlement_response_dto.dart';
import 'package:json_annotation/json_annotation.dart';
part 'settlement_list_response_dto.g.dart';

@JsonSerializable()
class SettlementListResponseDto {
  final List<SettlementResponseDto> data;
  final int page;
  final int size;
  final int totalElements;
  final int totalPages;
  final bool isFirst;
  final bool isLast;
  final bool? hasUnread;

  SettlementListResponseDto({
    required this.data,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
    required this.isFirst,
    required this.isLast,
    this.hasUnread,
  });

  SettlementListResponseDto copyWith({
    List<SettlementResponseDto>? data,
    int? page,
    int? size,
    int? totalElements,
    int? totalPages,
    bool? isFirst,
    bool? isLast,
    bool? hasUnread,
  }) {
    return SettlementListResponseDto(
      data: data ?? this.data,
      page: page ?? this.page,
      size: size ?? this.size,
      totalElements: totalElements ?? this.totalElements,
      totalPages: totalPages ?? this.totalPages,
      isFirst: isFirst ?? this.isFirst,
      isLast: isLast ?? this.isLast,
      hasUnread: hasUnread ?? this.hasUnread,
    );
  }

  factory SettlementListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SettlementListResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SettlementListResponseDtoToJson(this);
}
