// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cash_log_app/core/network/api_service.dart' as _i930;
import 'package:cash_log_app/core/network/network_module.dart' as _i773;
import 'package:cash_log_app/feature/data/repsotiroy/alert_repository_impl.dart'
    as _i364;
import 'package:cash_log_app/feature/data/repsotiroy/announcement_repository_impl.dart'
    as _i73;
import 'package:cash_log_app/feature/data/repsotiroy/auth_repository_impl.dart'
    as _i830;
import 'package:cash_log_app/feature/data/repsotiroy/expense_repository_impl.dart'
    as _i680;
import 'package:cash_log_app/feature/data/repsotiroy/friend_repository_impl.dart'
    as _i179;
import 'package:cash_log_app/feature/data/repsotiroy/inquiry_repository_impl.dart'
    as _i162;
import 'package:cash_log_app/feature/data/repsotiroy/presence_repository_impl.dart'
    as _i629;
import 'package:cash_log_app/feature/data/repsotiroy/settlement_repository_impl.dart'
    as _i487;
import 'package:cash_log_app/feature/data/repsotiroy/user_repository_impl.dart'
    as _i693;
import 'package:cash_log_app/feature/domain/repository/alert_repository.dart'
    as _i218;
import 'package:cash_log_app/feature/domain/repository/announcement_repository.dart'
    as _i787;
import 'package:cash_log_app/feature/domain/repository/auth_repository.dart'
    as _i989;
import 'package:cash_log_app/feature/domain/repository/cancel_friend_request_use_case.dart'
    as _i514;
import 'package:cash_log_app/feature/domain/repository/expense_repository.dart'
    as _i927;
import 'package:cash_log_app/feature/domain/repository/friend_repository.dart'
    as _i91;
import 'package:cash_log_app/feature/domain/repository/inquiry_repository.dart'
    as _i885;
import 'package:cash_log_app/feature/domain/repository/presence_repository.dart'
    as _i246;
import 'package:cash_log_app/feature/domain/repository/recent_keyword_repository.dart'
    as _i19;
import 'package:cash_log_app/feature/domain/repository/settlement_repository.dart'
    as _i25;
import 'package:cash_log_app/feature/domain/repository/user_repository.dart'
    as _i623;
import 'package:cash_log_app/feature/domain/use_case/accept_friend_request_use_case.dart'
    as _i490;
import 'package:cash_log_app/feature/domain/use_case/create_expense_use_case.dart'
    as _i478;
import 'package:cash_log_app/feature/domain/use_case/create_settlement_use_case.dart'
    as _i144;
import 'package:cash_log_app/feature/domain/use_case/delete_friend_use_case.dart'
    as _i387;
import 'package:cash_log_app/feature/domain/use_case/delete_inquiry_use_case.dart'
    as _i940;
import 'package:cash_log_app/feature/domain/use_case/disable_user_use_case.dart'
    as _i512;
import 'package:cash_log_app/feature/domain/use_case/edit_inquiry_use_case.dart'
    as _i565;
import 'package:cash_log_app/feature/domain/use_case/edit_my_info_use_case.dart'
    as _i653;
import 'package:cash_log_app/feature/domain/use_case/find_email_use_case.dart'
    as _i526;
import 'package:cash_log_app/feature/domain/use_case/get_announcement_detail_use_case.dart'
    as _i23;
import 'package:cash_log_app/feature/domain/use_case/get_announcement_List_use_case.dart'
    as _i656;
import 'package:cash_log_app/feature/domain/use_case/get_create_settlements_use_case.dart'
    as _i965;
import 'package:cash_log_app/feature/domain/use_case/get_expense_detail_use_case.dart'
    as _i978;
import 'package:cash_log_app/feature/domain/use_case/get_expense_stats_calendar_use_case.dart'
    as _i305;
import 'package:cash_log_app/feature/domain/use_case/get_expense_stats_daily_use_case.dart'
    as _i581;
import 'package:cash_log_app/feature/domain/use_case/get_expense_stats_use_case.dart'
    as _i977;
import 'package:cash_log_app/feature/domain/use_case/get_expenses_list_use_case.dart'
    as _i160;
import 'package:cash_log_app/feature/domain/use_case/get_friend_candidate_list_use_case.dart'
    as _i46;
import 'package:cash_log_app/feature/domain/use_case/get_friend_list_use_case.dart'
    as _i142;
import 'package:cash_log_app/feature/domain/use_case/get_friend_reqeust_list_use_case.dart'
    as _i339;
import 'package:cash_log_app/feature/domain/use_case/get_friend_responses_list_use_case.dart'
    as _i763;
import 'package:cash_log_app/feature/domain/use_case/get_inquiry_detail_use_case.dart'
    as _i158;
import 'package:cash_log_app/feature/domain/use_case/get_inquiry_List_use_case.dart'
    as _i948;
import 'package:cash_log_app/feature/domain/use_case/get_my_info_use_case.dart'
    as _i968;
import 'package:cash_log_app/feature/domain/use_case/get_notification_list_use_case.dart'
    as _i849;
import 'package:cash_log_app/feature/domain/use_case/get_participated_settlements_use_case.dart'
    as _i273;
import 'package:cash_log_app/feature/domain/use_case/get_settlement_detail_use_case.dart'
    as _i305;
import 'package:cash_log_app/feature/domain/use_case/heartbeat_use_case.dart'
    as _i39;
import 'package:cash_log_app/feature/domain/use_case/login_use_case.dart'
    as _i775;
import 'package:cash_log_app/feature/domain/use_case/login_with_google_use_case.dart'
    as _i491;
import 'package:cash_log_app/feature/domain/use_case/login_with_kakao_use_case.dart'
    as _i655;
import 'package:cash_log_app/feature/domain/use_case/login_with_naver_use_case.dart'
    as _i951;
import 'package:cash_log_app/feature/domain/use_case/modify_expense_use_case.dart'
    as _i131;
import 'package:cash_log_app/feature/domain/use_case/parse_expense_use_case.dart'
    as _i412;
import 'package:cash_log_app/feature/domain/use_case/read_alert_use_case.dart'
    as _i452;
import 'package:cash_log_app/feature/domain/use_case/read_all_alert_use_case.dart'
    as _i1015;
import 'package:cash_log_app/feature/domain/use_case/refresh_token_use_case.dart'
    as _i795;
import 'package:cash_log_app/feature/domain/use_case/reject_friend_request_use_case.dart'
    as _i732;
import 'package:cash_log_app/feature/domain/use_case/reset_password_use_case.dart'
    as _i676;
import 'package:cash_log_app/feature/domain/use_case/saved_inquiry_use_case.dart'
    as _i298;
import 'package:cash_log_app/feature/domain/use_case/search_settlements_use_case.dart'
    as _i77;
import 'package:cash_log_app/feature/domain/use_case/send_email_code_use_case.dart'
    as _i63;
import 'package:cash_log_app/feature/domain/use_case/send_friend_request_use_case.dart'
    as _i179;
import 'package:cash_log_app/feature/domain/use_case/send_phone_sms_code_use_case.dart'
    as _i502;
import 'package:cash_log_app/feature/domain/use_case/settlement_confirm_use_case.dart'
    as _i623;
import 'package:cash_log_app/feature/domain/use_case/sign_up_social_use_case.dart'
    as _i492;
import 'package:cash_log_app/feature/domain/use_case/sign_up_use_case.dart'
    as _i556;
import 'package:cash_log_app/feature/domain/use_case/update_participant_status_use_case.dart'
    as _i609;
import 'package:cash_log_app/feature/domain/use_case/update_settlement_participants_use_case.dart'
    as _i136;
import 'package:cash_log_app/feature/domain/use_case/update_settlement_use_case.dart'
    as _i85;
import 'package:cash_log_app/feature/domain/use_case/verify_email_code_use_case.dart'
    as _i987;
import 'package:cash_log_app/feature/domain/use_case/verify_phone_sms_code_use_case.dart'
    as _i199;
import 'package:cash_log_app/feature/presentation/announcement/announcement_view_model.dart'
    as _i346;
import 'package:cash_log_app/feature/presentation/auth/login/login_view_model.dart'
    as _i993;
import 'package:cash_log_app/feature/presentation/auth/signout/signout_view_model.dart'
    as _i610;
import 'package:cash_log_app/feature/presentation/auth/signup/signup_view_model.dart'
    as _i620;
import 'package:cash_log_app/feature/presentation/edit_my_info/edit_my_info_view_model.dart'
    as _i628;
import 'package:cash_log_app/feature/presentation/expense/expense_view_model.dart'
    as _i855;
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_confirm_screen/expense_confirm_view_model.dart'
    as _i369;
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_from_screen/expense_from_view_model.dart'
    as _i408;
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_input_screen/expense_input_view_model.dart'
    as _i841;
import 'package:cash_log_app/feature/presentation/expense_from/screen/image_crop_screen/image_crop_view_model.dart'
    as _i485;
import 'package:cash_log_app/feature/presentation/freind/screen/add_friend_screen/add_friend_view_model.dart'
    as _i365;
import 'package:cash_log_app/feature/presentation/freind/screen/friend_screen/friend_view_model.dart'
    as _i1037;
import 'package:cash_log_app/feature/presentation/inquiry/inquiry_view_model.dart'
    as _i1002;
import 'package:cash_log_app/feature/presentation/main/main_view_model.dart'
    as _i139;
import 'package:cash_log_app/feature/presentation/my_menu/my_menu_view_model.dart'
    as _i867;
import 'package:cash_log_app/feature/presentation/notification/notification_view_model.dart'
    as _i753;
import 'package:cash_log_app/feature/presentation/online_status_view_model.dart'
    as _i538;
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_detail_screen/settlement_detail_view_model.dart'
    as _i1048;
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_edit_screen/settlement_edit_view_model.dart'
    as _i590;
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_modify_confirm_screen/settlement_modify_confirm_view_model.dart'
    as _i269;
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_screen/settlement_view_model.dart'
    as _i234;
import 'package:cash_log_app/feature/presentation/settlement/screen/settlement_search_screen/settlement_search_view_model.dart'
    as _i719;
import 'package:cash_log_app/feature/presentation/splash/splash_view_model.dart'
    as _i833;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final networkModule = _$NetworkModule();
    gh.factory<_i19.RecentKeywordRepository>(
        () => _i19.RecentKeywordRepository());
    gh.factory<_i408.ExpenseFromViewModel>(() => _i408.ExpenseFromViewModel());
    gh.factory<_i485.ImageCropViewModel>(() => _i485.ImageCropViewModel());
    gh.lazySingleton<_i361.Dio>(() => networkModule.dio());
    gh.lazySingleton<_i930.ApiService>(
        () => networkModule.apiService(gh<_i361.Dio>()));
    gh.lazySingleton<_i25.SettlementRepository>(
        () => _i487.SettlementRepositoryImpl(gh<_i930.ApiService>()));
    gh.lazySingleton<_i885.InquiryRepository>(
        () => _i162.InquiryRepositoryImpl(gh<_i930.ApiService>()));
    gh.lazySingleton<_i91.FriendRepository>(
        () => _i179.FriendRepositoryImpl(gh<_i930.ApiService>()));
    gh.lazySingleton<_i989.AuthRepository>(
        () => _i830.AuthRepositoryImpl(gh<_i930.ApiService>()));
    gh.lazySingleton<_i787.AnnouncementRepository>(
        () => _i73.AnnouncementRepositoryImpl(gh<_i930.ApiService>()));
    gh.lazySingleton<_i940.DeleteInquiryUseCase>(
        () => _i940.DeleteInquiryUseCase(gh<_i885.InquiryRepository>()));
    gh.lazySingleton<_i565.EditInquiryUseCase>(
        () => _i565.EditInquiryUseCase(gh<_i885.InquiryRepository>()));
    gh.lazySingleton<_i948.GetInquiryListUseCase>(
        () => _i948.GetInquiryListUseCase(gh<_i885.InquiryRepository>()));
    gh.lazySingleton<_i158.GetInquiryDetailUseCase>(
        () => _i158.GetInquiryDetailUseCase(gh<_i885.InquiryRepository>()));
    gh.lazySingleton<_i298.SavedInquiryUseCase>(
        () => _i298.SavedInquiryUseCase(gh<_i885.InquiryRepository>()));
    gh.lazySingleton<_i218.AlertRepository>(
        () => _i364.AlertRepositoryImpl(gh<_i930.ApiService>()));
    gh.lazySingleton<_i927.ExpenseRepository>(
        () => _i680.ExpenseRepositoryImpl(gh<_i930.ApiService>()));
    gh.lazySingleton<_i623.UserRepository>(
        () => _i693.UserRepositoryImpl(gh<_i930.ApiService>()));
    gh.lazySingleton<_i246.PresenceRepository>(
        () => _i629.PresenceRepositoryImpl(gh<_i930.ApiService>()));
    gh.lazySingleton<_i849.GetNotificationListUseCase>(
        () => _i849.GetNotificationListUseCase(gh<_i218.AlertRepository>()));
    gh.lazySingleton<_i452.ReadAlertUseCase>(
        () => _i452.ReadAlertUseCase(gh<_i218.AlertRepository>()));
    gh.lazySingleton<_i1015.ReadAllAlertUseCase>(
        () => _i1015.ReadAllAlertUseCase(gh<_i218.AlertRepository>()));
    gh.factory<_i1002.InquiryViewModel>(() => _i1002.InquiryViewModel(
          gh<_i298.SavedInquiryUseCase>(),
          gh<_i948.GetInquiryListUseCase>(),
          gh<_i158.GetInquiryDetailUseCase>(),
          gh<_i940.DeleteInquiryUseCase>(),
          gh<_i565.EditInquiryUseCase>(),
        ));
    gh.lazySingleton<_i512.DisableUserUseCase>(
        () => _i512.DisableUserUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i775.LoginUseCase>(
        () => _i775.LoginUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i491.LoginWithGoogleUseCase>(
        () => _i491.LoginWithGoogleUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i655.LoginWithKakaoUseCase>(
        () => _i655.LoginWithKakaoUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i951.LoginWithNaverUseCase>(
        () => _i951.LoginWithNaverUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i795.RefreshTokenUseCase>(
        () => _i795.RefreshTokenUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i676.ResetPasswordUseCase>(
        () => _i676.ResetPasswordUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i63.SendEmailCodeUseCase>(
        () => _i63.SendEmailCodeUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i502.SendPhoneSmsCodeUseCase>(
        () => _i502.SendPhoneSmsCodeUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i492.SignUpSocialUseCase>(
        () => _i492.SignUpSocialUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i556.SignUpUseCase>(
        () => _i556.SignUpUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i987.VerifyEmailCodeUseCase>(
        () => _i987.VerifyEmailCodeUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i199.VerifyPhoneSmsCodeUseCase>(
        () => _i199.VerifyPhoneSmsCodeUseCase(gh<_i989.AuthRepository>()));
    gh.lazySingleton<_i144.CreateSettlementUseCase>(
        () => _i144.CreateSettlementUseCase(gh<_i25.SettlementRepository>()));
    gh.lazySingleton<_i965.GetCreateSettlementsUseCase>(() =>
        _i965.GetCreateSettlementsUseCase(gh<_i25.SettlementRepository>()));
    gh.lazySingleton<_i273.GetParticipatedSettlementsUseCase>(() =>
        _i273.GetParticipatedSettlementsUseCase(
            gh<_i25.SettlementRepository>()));
    gh.lazySingleton<_i305.GetSettlementDetailUseCase>(() =>
        _i305.GetSettlementDetailUseCase(gh<_i25.SettlementRepository>()));
    gh.lazySingleton<_i77.SearchSettlementsUseCase>(
        () => _i77.SearchSettlementsUseCase(gh<_i25.SettlementRepository>()));
    gh.lazySingleton<_i623.SettlementConfirmUseCase>(
        () => _i623.SettlementConfirmUseCase(gh<_i25.SettlementRepository>()));
    gh.lazySingleton<_i609.UpdateParticipantStatusUseCase>(() =>
        _i609.UpdateParticipantStatusUseCase(gh<_i25.SettlementRepository>()));
    gh.lazySingleton<_i136.UpdateSettlementParticipantsUseCase>(() =>
        _i136.UpdateSettlementParticipantsUseCase(
            gh<_i25.SettlementRepository>()));
    gh.lazySingleton<_i85.UpdateSettlementUseCase>(
        () => _i85.UpdateSettlementUseCase(gh<_i25.SettlementRepository>()));
    gh.lazySingleton<_i514.CancelFriendRequestUseCase>(
        () => _i514.CancelFriendRequestUseCase(gh<_i91.FriendRepository>()));
    gh.lazySingleton<_i490.AcceptFriendRequestUseCase>(
        () => _i490.AcceptFriendRequestUseCase(gh<_i91.FriendRepository>()));
    gh.lazySingleton<_i387.DeleteFriendUseCase>(
        () => _i387.DeleteFriendUseCase(gh<_i91.FriendRepository>()));
    gh.lazySingleton<_i46.GetFriendCandidateListUseCase>(
        () => _i46.GetFriendCandidateListUseCase(gh<_i91.FriendRepository>()));
    gh.lazySingleton<_i142.GetFriendListUseCase>(
        () => _i142.GetFriendListUseCase(gh<_i91.FriendRepository>()));
    gh.lazySingleton<_i339.GetFriendReqeustListUseCase>(
        () => _i339.GetFriendReqeustListUseCase(gh<_i91.FriendRepository>()));
    gh.lazySingleton<_i763.GetFriendResponsesListUseCase>(
        () => _i763.GetFriendResponsesListUseCase(gh<_i91.FriendRepository>()));
    gh.lazySingleton<_i732.RejectFriendRequestUseCase>(
        () => _i732.RejectFriendRequestUseCase(gh<_i91.FriendRepository>()));
    gh.lazySingleton<_i179.SendFriendRequestUseCase>(
        () => _i179.SendFriendRequestUseCase(gh<_i91.FriendRepository>()));
    gh.factory<_i719.SettlementSearchViewModel>(
        () => _i719.SettlementSearchViewModel(
              gh<_i77.SearchSettlementsUseCase>(),
              gh<_i19.RecentKeywordRepository>(),
              gh<_i305.GetSettlementDetailUseCase>(),
            ));
    gh.lazySingleton<_i656.GetAnnouncementListUseCase>(() =>
        _i656.GetAnnouncementListUseCase(gh<_i787.AnnouncementRepository>()));
    gh.lazySingleton<_i23.GetAnnouncementDetailUseCase>(() =>
        _i23.GetAnnouncementDetailUseCase(gh<_i787.AnnouncementRepository>()));
    gh.factory<_i833.SplashViewModel>(() => _i833.SplashViewModel(
          gh<_i795.RefreshTokenUseCase>(),
          gh<_i19.RecentKeywordRepository>(),
        ));
    gh.factory<_i753.NotificationViewModel>(() => _i753.NotificationViewModel(
          gh<_i849.GetNotificationListUseCase>(),
          gh<_i452.ReadAlertUseCase>(),
          gh<_i1015.ReadAllAlertUseCase>(),
        ));
    gh.lazySingleton<_i39.HeartbeatUseCase>(
        () => _i39.HeartbeatUseCase(gh<_i246.PresenceRepository>()));
    gh.lazySingleton<_i478.CreateExpenseUseCase>(
        () => _i478.CreateExpenseUseCase(gh<_i927.ExpenseRepository>()));
    gh.lazySingleton<_i978.GetExpenseDetailUseCase>(
        () => _i978.GetExpenseDetailUseCase(gh<_i927.ExpenseRepository>()));
    gh.lazySingleton<_i305.GetExpenseStatsCalendarUseCase>(() =>
        _i305.GetExpenseStatsCalendarUseCase(gh<_i927.ExpenseRepository>()));
    gh.lazySingleton<_i581.GetExpenseStatsDailyUseCase>(
        () => _i581.GetExpenseStatsDailyUseCase(gh<_i927.ExpenseRepository>()));
    gh.lazySingleton<_i977.GetExpenseStatsUseCase>(
        () => _i977.GetExpenseStatsUseCase(gh<_i927.ExpenseRepository>()));
    gh.lazySingleton<_i160.GetExpensesListUseCase>(
        () => _i160.GetExpensesListUseCase(gh<_i927.ExpenseRepository>()));
    gh.lazySingleton<_i131.ModifyExpenseuseCase>(
        () => _i131.ModifyExpenseuseCase(gh<_i927.ExpenseRepository>()));
    gh.lazySingleton<_i412.ParseExpenseUseCase>(
        () => _i412.ParseExpenseUseCase(gh<_i927.ExpenseRepository>()));
    gh.lazySingleton<_i653.EditMyInfoUseCase>(
        () => _i653.EditMyInfoUseCase(gh<_i623.UserRepository>()));
    gh.lazySingleton<_i526.FindEmailUseCase>(
        () => _i526.FindEmailUseCase(gh<_i623.UserRepository>()));
    gh.lazySingleton<_i968.GetMyInfoUseCase>(
        () => _i968.GetMyInfoUseCase(gh<_i623.UserRepository>()));
    gh.factory<_i993.LoginViewModel>(() => _i993.LoginViewModel(
          gh<_i775.LoginUseCase>(),
          gh<_i655.LoginWithKakaoUseCase>(),
          gh<_i491.LoginWithGoogleUseCase>(),
          gh<_i951.LoginWithNaverUseCase>(),
        ));
    gh.factory<_i346.AnnouncementViewModel>(() => _i346.AnnouncementViewModel(
          gh<_i656.GetAnnouncementListUseCase>(),
          gh<_i23.GetAnnouncementDetailUseCase>(),
        ));
    gh.factory<_i139.MainViewModel>(() => _i139.MainViewModel(
          gh<_i968.GetMyInfoUseCase>(),
          gh<_i977.GetExpenseStatsUseCase>(),
          gh<_i965.GetCreateSettlementsUseCase>(),
          gh<_i273.GetParticipatedSettlementsUseCase>(),
          gh<_i305.GetExpenseStatsCalendarUseCase>(),
          gh<_i160.GetExpensesListUseCase>(),
          gh<_i581.GetExpenseStatsDailyUseCase>(),
          gh<_i849.GetNotificationListUseCase>(),
        ));
    gh.factory<_i234.SettlementViewModel>(() => _i234.SettlementViewModel(
          gh<_i968.GetMyInfoUseCase>(),
          gh<_i965.GetCreateSettlementsUseCase>(),
          gh<_i273.GetParticipatedSettlementsUseCase>(),
          gh<_i305.GetSettlementDetailUseCase>(),
          gh<_i77.SearchSettlementsUseCase>(),
          gh<_i623.SettlementConfirmUseCase>(),
        ));
    gh.factory<_i369.ExpenseConfirmViewModel>(() =>
        _i369.ExpenseConfirmViewModel(gh<_i144.CreateSettlementUseCase>()));
    gh.factory<_i610.SignoutViewModel>(
        () => _i610.SignoutViewModel(gh<_i512.DisableUserUseCase>()));
    gh.factory<_i1048.SettlementDetailViewModel>(
        () => _i1048.SettlementDetailViewModel(
              gh<_i609.UpdateParticipantStatusUseCase>(),
              gh<_i968.GetMyInfoUseCase>(),
              gh<_i142.GetFriendListUseCase>(),
              gh<_i305.GetSettlementDetailUseCase>(),
            ));
    gh.factory<_i620.SignupViewModel>(() => _i620.SignupViewModel(
          gh<_i556.SignUpUseCase>(),
          gh<_i775.LoginUseCase>(),
          gh<_i502.SendPhoneSmsCodeUseCase>(),
          gh<_i199.VerifyPhoneSmsCodeUseCase>(),
          gh<_i63.SendEmailCodeUseCase>(),
          gh<_i987.VerifyEmailCodeUseCase>(),
          gh<_i492.SignUpSocialUseCase>(),
          gh<_i951.LoginWithNaverUseCase>(),
          gh<_i491.LoginWithGoogleUseCase>(),
          gh<_i655.LoginWithKakaoUseCase>(),
          gh<_i526.FindEmailUseCase>(),
          gh<_i676.ResetPasswordUseCase>(),
        ));
    gh.lazySingleton<_i538.OnlineStatusViewModel>(
        () => _i538.OnlineStatusViewModel(gh<_i39.HeartbeatUseCase>()));
    gh.factory<_i365.AddFriendViewModel>(() => _i365.AddFriendViewModel(
          gh<_i46.GetFriendCandidateListUseCase>(),
          gh<_i179.SendFriendRequestUseCase>(),
          gh<_i514.CancelFriendRequestUseCase>(),
        ));
    gh.factory<_i867.MyMenuViewModel>(
        () => _i867.MyMenuViewModel(gh<_i968.GetMyInfoUseCase>()));
    gh.factory<_i269.SettlementModifyConfirmViewModel>(
        () => _i269.SettlementModifyConfirmViewModel(
              gh<_i144.CreateSettlementUseCase>(),
              gh<_i136.UpdateSettlementParticipantsUseCase>(),
              gh<_i85.UpdateSettlementUseCase>(),
            ));
    gh.factory<_i1037.FriendViewModel>(() => _i1037.FriendViewModel(
          gh<_i142.GetFriendListUseCase>(),
          gh<_i763.GetFriendResponsesListUseCase>(),
          gh<_i339.GetFriendReqeustListUseCase>(),
          gh<_i490.AcceptFriendRequestUseCase>(),
          gh<_i732.RejectFriendRequestUseCase>(),
          gh<_i514.CancelFriendRequestUseCase>(),
          gh<_i387.DeleteFriendUseCase>(),
        ));
    gh.factory<_i590.SettlementEditViewModel>(
        () => _i590.SettlementEditViewModel(
              gh<_i968.GetMyInfoUseCase>(),
              gh<_i142.GetFriendListUseCase>(),
              gh<_i412.ParseExpenseUseCase>(),
              gh<_i85.UpdateSettlementUseCase>(),
            ));
    gh.factory<_i841.ExpenseInputViewModel>(() => _i841.ExpenseInputViewModel(
          gh<_i412.ParseExpenseUseCase>(),
          gh<_i478.CreateExpenseUseCase>(),
          gh<_i142.GetFriendListUseCase>(),
          gh<_i144.CreateSettlementUseCase>(),
        ));
    gh.factory<_i628.EditMyInfoViewModel>(() => _i628.EditMyInfoViewModel(
          gh<_i502.SendPhoneSmsCodeUseCase>(),
          gh<_i199.VerifyPhoneSmsCodeUseCase>(),
          gh<_i968.GetMyInfoUseCase>(),
          gh<_i653.EditMyInfoUseCase>(),
        ));
    gh.factory<_i855.ExpenseViewModel>(() => _i855.ExpenseViewModel(
          gh<_i305.GetExpenseStatsCalendarUseCase>(),
          gh<_i581.GetExpenseStatsDailyUseCase>(),
          gh<_i978.GetExpenseDetailUseCase>(),
          gh<_i131.ModifyExpenseuseCase>(),
        ));
    return this;
  }
}

class _$NetworkModule extends _i773.NetworkModule {}
