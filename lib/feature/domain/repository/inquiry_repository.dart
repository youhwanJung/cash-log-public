import 'package:cash_log_app/core/error/api_result.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/login_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/refresh_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/saved_inquiry_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_email_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_phone_sms_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/verify_phone_sms_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_detail_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/inquiry_item_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/login_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/saved_inquiry_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/send_phone_sms_code_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/sign_up_response_dto.dart';

abstract class InquiryRepository {
  Future<ApiResult<SavedInquiryResponseDto>> savedInquiry(SavedInquiryRequestDto requestDto);
  Future<ApiResult<SavedInquiryResponseDto>> editInquiry(SavedInquiryRequestDto requestDto, int id);
  Future<ApiResult<List<InquiryItemResponseDto>>> getInquiryList();
  Future<ApiResult<SavedInquiryResponseDto>> deleteInquiry(int id);
  Future<ApiResult<SavedInquiryResponseDto>> getInquiryDetail(int id);
}