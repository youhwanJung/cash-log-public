import 'package:cash_log_app/feature/data/dto/request_dto/edit_my_info_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/settlement_request_dto.dart';
import 'package:dio/dio.dart';

class EditMyInfoRequestDto {
  final EditMyInfoDto profile;
  final MultipartFile? image;

  EditMyInfoRequestDto({
    required this.profile,
    this.image,
  });
}