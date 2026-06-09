import 'package:cash_log_app/feature/data/dto/request_dto/inquiry_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/settlement_request_dto.dart';
import 'package:dio/dio.dart';

class SavedInquiryRequestDto {
  final InquiryRequestDto inquiryRequestDto;
  final List<MultipartFile>? images;

  SavedInquiryRequestDto({
    required this.inquiryRequestDto,
    this.images,
  });
}