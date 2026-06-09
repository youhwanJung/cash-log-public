import 'dart:convert';

import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/core/error/safe_api_call.dart';
import 'package:cash_log_app/core/network/api_service.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/edit_my_info_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/find_email_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/user_repository.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: UserRepository)
class UserRepositoryImpl implements UserRepository {
  final ApiService _apiService;

  UserRepositoryImpl(this._apiService);

  @override
  Future<ApiResult<UserResponseDto>> getMyInfo() {
    return safeApiCall(() async {
      return await _apiService.getMyInfo();
    });
  }

  @override
  Future<ApiResult<UserResponseDto>> editMyInfo(EditMyInfoRequestDto requestDto) async {

    final profileMultipartFile = MultipartFile.fromString(
      jsonEncode(requestDto.profile.toJson()),
      contentType: MediaType('application', 'json'),
    );

    return safeApiCall(() => _apiService.editMyInfo(profileMultipartFile, requestDto.image));
  }

  @override
  Future<ApiResult<FindEmailResponseDto>> findEmail(String phone) {
    return safeApiCall(() => _apiService.findEmailByPhone(phone));
  }
}