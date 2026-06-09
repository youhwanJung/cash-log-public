// api_service.dart

import 'package:cash_log_app/core/network/api_response.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/disable_user_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/login_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/parse_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/refresh_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/reset_password_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_email_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_friend_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_phone_sms_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/sign_up_social_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/social_login_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/update_participant_status_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/update_participants_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/verify_phone_sms_code_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_detail_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/disable_user_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_calendar_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_daily_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expenses_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/find_email_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_candidate_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/inquiry_item_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/login_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_read_all_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/parse_expense_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/saved_inquiry_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/send_friend_request_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/send_phone_sms_code_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/sign_up_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/social_login_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'api_endpoints.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  //======= Auth =======

  @POST(ApiEndPoints.login)
  Future<ApiResponse<LoginResponseDto>> login(@Body() LoginRequestDto request);

  @POST(ApiEndPoints.signup)
  Future<ApiResponse<SignUpResponseDto>> signup(
      @Body() SignUpRequestDto request);

  @POST(ApiEndPoints.signupSocial)
  Future<ApiResponse<SignUpResponseDto>> signupSocial(
      @Body() SignUpSocialRequestDto request);

  @POST(ApiEndPoints.refresh)
  Future<ApiResponse<LoginResponseDto>> refresh(
      @Body() RefreshRequestDto request);

  @GET(ApiEndPoints.getMyInfo)
  Future<ApiResponse<UserResponseDto>> getMyInfo();

  @PATCH(ApiEndPoints.editMyInfo)
  @MultiPart()
  Future<ApiResponse<UserResponseDto>> editMyInfo(
    @Part(name: 'profile') MultipartFile profile,
    @Part(name: 'image') MultipartFile? image,
  );

  @POST(ApiEndPoints.sendPhoneSmsCode)
  Future<ApiResponse<SendPhoneSmsCodeResponseDto>> sendPhoneSmsCode(
    @Body() SendPhoneSmsCodeRequestDto body,
  );

  @POST(ApiEndPoints.verifyPhoneSmsCode)
  Future<ApiResponse<SendPhoneSmsCodeResponseDto>> verifyPhoneSmsCode(
    @Body() VerifyPhoneSmsCodeRequestDto body,
  );

  @POST(ApiEndPoints.sendEmailCode)
  Future<ApiResponse<SendPhoneSmsCodeResponseDto>> sendEmailCode(
    @Body() SendEmailCodeRequestDto body,
  );

  @POST(ApiEndPoints.verifyEmailCode)
  Future<ApiResponse<SendPhoneSmsCodeResponseDto>> verifyEmailCode(
    @Body() VerifyPhoneSmsCodeRequestDto body,
  );

  @POST(ApiEndPoints.socialLogin)
  Future<ApiResponse<SocialLoginResponseDto>> socialLogin(
      @Body() SocialLoginRequestDto body,
  );

  @GET(ApiEndPoints.findEmailByPhone)
  Future<ApiResponse<FindEmailResponseDto>> findEmailByPhone(
      @Query('phoneNumber') String phoneNumber,
  );

  @POST(ApiEndPoints.resetPssword)
  Future<ApiResponse<UserResponseDto>> resetPassword(
      @Body() ResetPasswordRequestDto body,
  );

  @DELETE(ApiEndPoints.disableUser)
  Future<ApiResponse<DisableUserResponseDto>> disableUser(
      @Body() DisableUserRequestDto body,
  );

  //======= Announcement =======

  @GET(ApiEndPoints.getAnnouncementList)
  Future<ApiResponse<List<AnnouncementListResponseDto>>> getAnnouncementList();

  @GET(ApiEndPoints.getAnnoucementDetail)
  Future<ApiResponse<AnnouncementDetailResponseDto>> getAnnouncementDetail(
    @Path('noticeId') int noticeId,
  );

  //======= Inquiry =======
  @POST(ApiEndPoints.inquiries)
  @MultiPart()
  Future<ApiResponse<SavedInquiryResponseDto>> savedInquiry(
    @Part(name: 'inquiry') MultipartFile inquiryJson,
    @Part(name: 'images') List<MultipartFile>? images,
  );

  @GET(ApiEndPoints.getInquiryList)
  Future<ApiResponse<List<InquiryItemResponseDto>>> getInquiryList();

  @GET(ApiEndPoints.getInquiryDetail)
  Future<ApiResponse<SavedInquiryResponseDto>> getInquiryDetail(
      @Path('id') int id,
  );

  @DELETE(ApiEndPoints.deleteInquiry)
  Future<ApiResponse<SavedInquiryResponseDto>> deleteInquiry(
      @Path('id') int id,
  );

  @PATCH(ApiEndPoints.editInquiry)
  @MultiPart()
  Future<ApiResponse<SavedInquiryResponseDto>> editInquiry(
      @Path('id') int id,
      @Part(name: 'inquiry') MultipartFile inquiryJson,
      @Part(name: 'images') List<MultipartFile>? images,
  );

  //======= Expense =======

  @POST(ApiEndPoints.expenses)
  @MultiPart()
  Future<ApiResponse<ParseExpenseResponseDto>> createExpense(
    @Part(name: 'expense') MultipartFile expenseJson,
    @Part(name: 'images') List<MultipartFile>? images,
  );

  @POST(ApiEndPoints.parseExpense)
  Future<ApiResponse<ParseExpenseResponseDto>> parseExpense(
    @Body() ParseExpenseRequestDto body,
  );

  @GET(ApiEndPoints.getExpenseStats)
  Future<ApiResponse<ExpenseStatsResponseDto>> getExpenseStats();

  @GET(ApiEndPoints.getExpenseStatsCalendar)
  Future<ApiResponse<ExpenseStatsCalendarResponseDto>> getExpenseStatsCalendar(
    @Query('month') String? month,
  );

  @GET(ApiEndPoints.getExpenseStatsDaily)
  Future<ApiResponse<List<ExpenseStatsDailyResponseDto>>> getExpenseStatsDaily(
    @Query('date') String? date,
    @Query("dir") String? dir,
    @Query("sort") String? sort,
  );

  @GET(ApiEndPoints.expenseDetail)
  Future<ApiResponse<ParseExpenseResponseDto>> getExpenseDetail(
    @Path('expenseId') int? expenseId,
  );

  @PUT(ApiEndPoints.expenseDetail)
  @MultiPart()
  Future<ApiResponse<ParseExpenseResponseDto>> modifyExpense(
    @Path('expenseId') int expenseId,
    @Part(name: 'expense') MultipartFile expenseJson,
    // @Part(name: 'images') List<MultipartFile> images, 이거 이미지 뭐로 들어가는거야..
  );

  @GET(ApiEndPoints.expenses)
  Future<ApiResponse<ExpensesListResponseDto>> getExpenses({
    @Query("startDate") String? startDate,
    @Query("endDate") String? endDate,
    @Query("page") int? page,
    @Query("size") int? size,
  });

//======= Settlement =======

  @POST(ApiEndPoints.settlements)
  @MultiPart()
  Future<ApiResponse<CreateSettlementResponseDto>> createSettlement(
    @Part(name: 'settlement') MultipartFile settlementJson,
    @Part(name: 'images') List<MultipartFile>? images,
  );

  @GET(ApiEndPoints.settlementsDetail)
  Future<ApiResponse<CreateSettlementResponseDto>> getSettlementDetail(
    @Path('settlementId') int settlementId,
  );

  @GET(ApiEndPoints.getCreatedSettlements)
  Future<ApiResponse<SettlementListResponseDto>> getCreatedSettlements(
    @Query('status') String? status,
    @Query("page") int? page,
    @Query("size") int? size,
    @Query("dir") String? sortDir,
    @Query("sort") String? sortName,
  );

  @GET(ApiEndPoints.getParticipatedSettlements)
  Future<ApiResponse<SettlementListResponseDto>> getParticipatedSettlements(
    @Query('status') String? status,
    @Query("page") int? page,
    @Query("size") int? size,
    @Query("dir") String? sortDir,
    @Query("sort") String? sortName,
  );

  @PATCH(ApiEndPoints.updateParticipantStatus)
  Future<ApiResponse<CreateSettlementResponseDto>> updateParticipantStatus(
    @Path('participantId') int participantId,
    @Body() UpdateParticipantStatusRequestDto request,
  );

  @PUT(ApiEndPoints.updateSettlements)
  @MultiPart()
  Future<ApiResponse<CreateSettlementResponseDto>> updateSettlement(
    @Path('settlementId') int settlementId,
    @Part(name: 'settlement') MultipartFile settlementJson,
    @Part(name: 'images') List<MultipartFile>? images,
  );

  @PUT(ApiEndPoints.updateSettlementParticipants)
  Future<ApiResponse<CreateSettlementResponseDto>> updateSettlementParticipants(
    @Path('settlementId') int settlementId,
    @Body() UpdateParticipantsRequestDto body,
  );

  @GET(ApiEndPoints.searchSettlements)
  Future<ApiResponse<SettlementListResponseDto>> searchSettlements(
    @Query('keyword') String keyword,
  );

  @POST(ApiEndPoints.settlementConfirm)
  Future<ApiResponse<CreateSettlementResponseDto>> settlementConfirm(
    @Path('settlementId') int settlementId,
  );

  //======= Friend =======

  @GET(ApiEndPoints.getFriendList)
  Future<ApiResponse<FriendListResponseDto>> getFriendList({
    @Query("page") int? page,
    @Query("size") int? size,
    @Query("dir") String? dir,
    @Query("sort") String? sort,
    @Query("keyword") String? keyword,
  });

  @GET(ApiEndPoints.getFriendResponseList)
  Future<ApiResponse<FriendListResponseDto>> getFriendResponseList({
    @Query("page") int? page,
    @Query("size") int? size,
  });

  @GET(ApiEndPoints.getFriendRequestsList)
  Future<ApiResponse<FriendListResponseDto>> getFriendRequestList({
    @Query("page") int? page,
    @Query("size") int? size,
  });

  @GET(ApiEndPoints.getFriendCandidateList)
  Future<ApiResponse<FriendCandidateListResponseDto>> getFriendCandidateList({
    @Query("page") int? page,
    @Query("size") int? size,
    @Query("dir") String? sortDir,
    @Query("sort") String? sortName,
    @Query("nickname") String? nickname,
    @Query("phoneLast4") List<String>? phoneLast4,
  });

  @POST(ApiEndPoints.sendFriendRequest)
  Future<ApiResponse<SendFriendRequestResponseDto>> sendFriendRequest(
    @Body() SendFriendRequestDto body,
  );

  @POST(ApiEndPoints.acceptFriendRequest)
  Future<ApiResponse<SendFriendRequestResponseDto>> acceptFriendRequest(
    @Path('id') int id,
  );

  @POST(ApiEndPoints.rejectFriendRequest)
  Future<ApiResponse<SendFriendRequestResponseDto>> rejectFriendRequest(
    @Path('id') int id,
  );

  @POST(ApiEndPoints.cancelFriendRequest)
  Future<ApiResponse<SendFriendRequestResponseDto>> cancelFriendRequest(
    @Path('requsetId') int requestId,
  );

  @DELETE(ApiEndPoints.deleteFriend)
  Future<ApiResponse<SendFriendRequestResponseDto>> deleteFriend(
    @Path('id') int id,
  );

  //======= Presence =======

  @POST(ApiEndPoints.heartbeat)
  Future<ApiResponse<void>> heartbeat();

  //========================

  @GET(ApiEndPoints.alerts)
  Future<ApiResponse<NotificationListResponseDto>> getNotificationList();

  @POST(ApiEndPoints.readAlert)
  Future<ApiResponse<NotificationItemResponseDto>> readAlert(
      @Path('id') int id);

  @PATCH(ApiEndPoints.readAllAlert)
  Future<ApiResponse<NotificationReadAllResponseDto>> readAllAlert();
}
