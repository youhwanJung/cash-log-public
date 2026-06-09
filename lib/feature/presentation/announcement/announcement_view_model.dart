import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_detail_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/announcement_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_list_response_dto.dart';
import 'package:cash_log_app/feature/domain/use_case/get_announcement_List_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_announcement_detail_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_notification_list_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/read_alert_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/read_all_alert_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

/// ㅅㅂ mock임
class Announcement {
  final String title;
  final String date;

  Announcement({
    required this.title,
    required this.date,
  });
}

@injectable
class AnnouncementViewModel extends ChangeNotifier {
  final GetAnnouncementListUseCase _getAnnouncementListUseCase;
  final GetAnnouncementDetailUseCase _getAnnouncementDetailUseCase;

  AnnouncementViewModel(
      this._getAnnouncementListUseCase,
      this._getAnnouncementDetailUseCase,
  );

  List<AnnouncementListResponseDto>? _announcementList;
  List<AnnouncementListResponseDto>? get announcementList => _announcementList;

  AnnouncementDetailResponseDto? _announcementDetail;
  AnnouncementDetailResponseDto? get announcementDetail => _announcementDetail;

  bool _isGetAnnouncementLoading = false;
  bool get isGetAnnouncementLoading => _isGetAnnouncementLoading;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  bool _isDisposed = false;

  final List<Announcement> mockAnnouncements = [
    Announcement(
      title: '서비스 점검 안내',
      date: '2026-04-09 10:00',
    ),
    Announcement(
      title: '신규 기능 업데이트 안내',
      date: '2026-04-08 14:30',
    ),
    Announcement(
      title: '이벤트 당첨자 발표',
      date: '2026-04-07 18:00',
    ),
    Announcement(
      title: '개인정보 처리방침 변경 안내',
      date: '2026-04-05 09:00',
    ),
  ];

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  Future<void> init() async {
    await Future.wait([
      getAnnouncementList()
    ]);
  }

  @override
  void notifyListeners() {
    if (!_isDisposed) super.notifyListeners();
  }

  Future<bool> getAnnouncementList() async {
    return handleApi(
      request: () => _getAnnouncementListUseCase.execute(),
      onLoadingStart: () {
        _isGetAnnouncementLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isGetAnnouncementLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        _announcementList = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<AnnouncementDetailResponseDto?> getAnnouncementDetail(int noticeId) async {
    await handleApi(
      request: () => _getAnnouncementDetailUseCase.execute(noticeId),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        _announcementDetail = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
    return _announcementDetail;
  }

  void clearErrorState() {
    _errorState = null;
  }
}