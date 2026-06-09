import 'package:cash_log_app/feature/domain/model/settlement.dart';
import 'package:dio/dio.dart';

class CreateSettlement {
  final Settlement settlement;
  final List<MultipartFile>? images;

  CreateSettlement({
    required this.settlement,
    this.images,
  });
}