import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_settlement_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/edit_my_info_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/settlement_repository.dart';
import 'package:cash_log_app/feature/domain/repository/user_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class EditMyInfoUseCase {
  final UserRepository _repository;

  EditMyInfoUseCase(this._repository);

  Future<ApiResult<UserResponseDto>> execute(EditMyInfoRequestDto requestDto) async {
    return await _repository.editMyInfo(requestDto);
  }
}
