import 'package:cash_log_app/feature/data/dto/request_dto/settlement_request_dto.dart';
import 'package:dio/dio.dart';

class CreateSettlementRequestDto {
  final SettlementRequestDto settlement;
  final List<MultipartFile>? images;

  CreateSettlementRequestDto({
    required this.settlement,
    this.images,
  });
}