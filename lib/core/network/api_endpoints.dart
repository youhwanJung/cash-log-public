// api_endpoints.dart

class ApiEndPoints {
  static const String login = "/v1/api/auth/login"; // 로그인
  static const String signup = "/v1/api/users"; // 회원가입
  static const String signupSocial = "/v1/api/users/social"; // 쇼셜 회원가입
  static const String refresh = "/v1/api/auth/refresh"; // 토큰 리프레쉬 (자동 로그인)
  static const String getMyInfo = "/v1/api/users/me"; // 내 정보 가져오기.
  static const String editMyInfo = "/v1/api/users/me"; // 내 정보 가져오기.
  static const String sendPhoneSmsCode = "/v1/api/auth/sms-send"; // 휴대폰에 인증코드 발송하기
  static const String verifyPhoneSmsCode = "/v1/api/auth/sms-verify"; // 휴대폰에 인증코드 검증하기
  static const String sendEmailCode = "/v1/api/auth/email-send"; // 휴대폰에 인증코드 발송하기
  static const String verifyEmailCode = "/v1/api/auth/email-verify"; // 휴대폰에 인증코드 검증하기
  static const String socialLogin = "/v1/api/auth/social/login"; // 소셜 로그인
  static const String findEmailByPhone = "/v1/api/users/email"; // 전화번호로 이메일 찾기
  static const String resetPssword = "/v1/api/auth/password/reset"; // 비밀번호 변경하기
  static const String disableUser = "/v1/api/auth/disable"; //회원 탈퇴

  static const String getAnnouncementList = '/v1/api/notices'; // 공지사항 리스트 가져오기
  static const String getAnnoucementDetail = '/v1/api/notices/{noticeId}'; // 공지사항 디테일정보 가져오기.

  static const String inquiries = '/v1/api/inquiries'; // 1:1 문의 내역 생성
  static const String getInquiryList = '$inquiries/me'; // 1:1 문의 내역 리스트 가져오기.
  static const String getInquiryDetail = '$inquiries/{id}'; // 1:1 문의 내용 디테일 내용 가져오기.
  static const String deleteInquiry = "$inquiries/{id}"; // 1:1 문의 삭제
  static const String editInquiry = "$inquiries/{id}"; // 1:1 문의 편집

  static const String expenses ='v1/api/expenses'; // 소비 저장하기 , 전체 소비 현황 가져오기,
  static const String parseExpense = '$expenses/parse'; // ocr 데이터 전처리.
  static const String getExpenseStats = '$expenses/stats'; // 내 소비 현황 가져오기.
  static const String getExpenseStatsCalendar = '$getExpenseStats/calendar'; // 월별 소비 현황 가져오기.
  static const String getExpenseStatsDaily = '$getExpenseStats/daily'; // 하루 소비 현황 가져오기.
  static const String expenseDetail = '$expenses/{expenseId}'; // GET 단건, PATCH 수정, DELETE 삭제

  static const String settlements = '/v1/api/settlements'; // 정산 저장하기
  static const String settlementsDetail = '$settlements/{settlementId}'; // 정산 상세 내용 가져오기
  static const String getCreatedSettlements = '$settlements/created'; // 정산 내역 가져오기 (내가 만든).
  static const String getParticipatedSettlements = '$settlements/participated'; // 정산 내역 가져오기 (내가 참여한).
  static const String updateParticipantStatus = '$settlements/participants/{participantId}/status'; // 참여자 결제 상태 변경
  static const String updateSettlements = '$settlements/{settlementId}'; // 정산 전체 정보 수정.
  static const String updateSettlementParticipants = '$settlements/{settlementId}/participants'; // 정산 참여자 수정
  static const String searchSettlements = '$settlements/search'; // 정산 키워드 검색
  static const String settlementConfirm = '$settlements/{settlementId}/confirm'; // 정산 참여자가 정산 생성자에게 확인 요청 보내기.

  static const String getFriendList = "/v1/api/friends"; // 친구 목록 가져오기 (전체).
  static const String getFriendResponseList = "$getFriendList/responses"; // 친구 목록 가져오기 (요청 받음).
  static const String getFriendRequestsList = "$getFriendList/requests"; // 친구 목록 가져오기 (요청 보냄).
  static const String getFriendCandidateList = '$getFriendList/candidates'; // 전화번호 목록에서 친구 추가할 수있는 목록 가져오기.
  static const String sendFriendRequest = "$getFriendList/send"; // 친구 요청 보내기.
  static const String cancelFriendRequest = "$getFriendList/cancel/{requsetId}"; // 친구 요청 취소하기.
  static const String acceptFriendRequest = '$sendFriendRequest/{id}/accept'; // 받은 친구 요청 수락하기.
  static const String deleteFriend = '$getFriendList/{id}'; // 친구 삭제하기
  static const String rejectFriendRequest = '$sendFriendRequest/{id}/rejected'; // 받은 친구 요청 거절하기.

  static const String heartbeat = '/v1/api/presences/heartbeat'; // 유저 활동중 상태 업데이트.

  static const String alerts = 'v1/api/alerts'; // 알람리스트 가져오기.
  static const String readAlert = '$alerts/read/{id}'; // 단일 알림 읽기.
  static const String readAllAlert = '$alerts/read-all'; // 단일 알림 읽기.
}