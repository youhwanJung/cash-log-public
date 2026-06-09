import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/edit_my_info_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/find_email_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';

abstract class
UserRepository {
  Future<ApiResult<UserResponseDto>> getMyInfo();
  Future<ApiResult<UserResponseDto>> editMyInfo(EditMyInfoRequestDto requestDto);
  Future<ApiResult<FindEmailResponseDto>> findEmail(String phone);
}