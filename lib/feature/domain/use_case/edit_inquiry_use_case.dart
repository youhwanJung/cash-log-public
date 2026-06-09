import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_settlement_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/edit_my_info_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/saved_inquiry_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/saved_inquiry_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/inquiry_repository.dart';
import 'package:cash_log_app/feature/domain/repository/settlement_repository.dart';
import 'package:cash_log_app/feature/domain/repository/user_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class EditInquiryUseCase {
  final InquiryRepository _repository;

  EditInquiryUseCase(this._repository);

  Future<ApiResult<SavedInquiryResponseDto>> execute(SavedInquiryRequestDto requestDto, int id) async {
    return await _repository.editInquiry(requestDto, id);
  }
}
