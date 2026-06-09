import 'package:cash_log_app/core/common_widget/drop_down_menu/app_drop_down_menu.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/enum/settlement_status.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/expenses_list_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_calendar_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_daily_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/use_case/get_create_settlements_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_expense_stats_calendar_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_expense_stats_daily_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_expense_stats_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_expenses_list_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_my_info_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_notification_list_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_participated_settlements_use_case.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:injectable/injectable.dart';

@injectable
class MainViewModel extends ChangeNotifier {
  final GetMyInfoUseCase _getMeUseCase;
  final GetExpenseStatsUseCase _getExpenseStatsUseCase;
  final GetCreateSettlementsUseCase _getCreateSettlementsUseCase;
  final GetParticipatedSettlementsUseCase _getParticipatedSettlementsUseCase;
  final GetExpenseStatsCalendarUseCase _getExpenseStatsCalendarUseCase;
  final GetExpensesListUseCase _getExpensesListUseCase;
  final GetExpenseStatsDailyUseCase _getExpenseStatsDailyUseCase;
  final GetNotificationListUseCase _getNotificationListUseCase;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  UserResponseDto? _userInfo;
  UserResponseDto? get userInfo => _userInfo;

  ExpenseStatsResponseDto? _expenseStats;
  ExpenseStatsResponseDto? get expenseStats => _expenseStats;

  SettlementListResponseDto? _createdSettlements;
  SettlementListResponseDto? get createdSettlements => _createdSettlements;

  SettlementListResponseDto? _participatedSettlements;
  SettlementListResponseDto? get participatedSettlements => _participatedSettlements;

  List<SettlementResponseDto>? _pendingSettlements;
  List<SettlementResponseDto>? get pendingSettlements => _pendingSettlements;

  ExpenseStatsCalendarResponseDto? _expenseStatsCalendar;
  ExpenseStatsCalendarResponseDto? get expenseStatsCalendar => _expenseStatsCalendar;

  List<ExpenseResponseDto>? _expenseWeek;
  List<ExpenseResponseDto>? get expenseWeek => _expenseWeek;

  List<ExpenseStatsDailyResponseDto>? _selectExpenseStatsDailyList;
  List<ExpenseStatsDailyResponseDto>? get selectExpenseStatsDailyList => _selectExpenseStatsDailyList;

  NotificationListResponseDto? _notificationList;
  NotificationListResponseDto? get notificationList => _notificationList;

  int? _dailyExpenseTotalMount;
  int? get dailyExpenseTotalMount => _dailyExpenseTotalMount;

  DateTime _selectDate = DateTime.now();
  DateTime get selectDate => _selectDate;

  final List<String> _daysOfWeek = ['일', '월', '화', '수', '목', '금', '토'];
  List<String> get daysOfWeek => _daysOfWeek;

  List<int> get weekDates => _weekDateTimes.map((d) => d.day).toList();

  final List<DateTime> _weekDateTimes = List.generate(7, (i) {
    final now = DateTime.now();
    final sunday = now.subtract(Duration(days: now.weekday % 7));
    return sunday.add(Duration(days: i));
  });

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<DateTime> get weekDateTimes => _weekDateTimes;

  MainViewModel(
      this._getMeUseCase,
      this._getExpenseStatsUseCase,
      this._getCreateSettlementsUseCase,
      this._getParticipatedSettlementsUseCase,
      this._getExpenseStatsCalendarUseCase,
      this._getExpensesListUseCase,
      this._getExpenseStatsDailyUseCase,
      this._getNotificationListUseCase,
  );

  Future<void> loadAll() async {
    _isLoading = true;
    notifyListeners();

    await Future.wait([
      getNotificationList(),
      getExpenseStats(),
      getMyInfo(),
      getExpenseStatsWeek(),
      getExpenseStatsDaily(),
    ]);

    await createPendingSettlements();

    _isLoading = false;
    notifyListeners();
  }

  /// 날짜 데이터 설정
  void setSelectDate(DateTime date) {
    _selectDate = date;
    notifyListeners();
  }

  /// 내 정보 가져오기.
  Future<bool> getMyInfo() async {
    return handleApi(
      request: () => _getMeUseCase.execute(),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        _userInfo = data;
        await SecureStorage.saveUserInfo(data);
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 소비 통계 정보 가져오기.
  Future<bool> getExpenseStats() async {
    return handleApi(
      request: () => _getExpenseStatsUseCase.execute(),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        _expenseStats = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 내가 만든 정산 미완료 목록 리스트 가져오기.
  Future<bool> getCreatedSettlements() async {
    return handleApi(
      request: () => _getCreateSettlementsUseCase.execute(status: SettlementStatus.pending),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        _createdSettlements = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  ///내가 참여한 정산 미완료 목록 리스트 가져오기.
  Future<bool> getParticipatedSettlements() async {
    return handleApi(
      request: () => _getParticipatedSettlementsUseCase.execute(status: SettlementStatus.pending),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        _participatedSettlements = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  ///일 별 지출현황 가져오기.
  Future<bool> getExpenseStatsDaily({String? date}) async {
    final targetDate = date ?? DateFormat('yyyy-MM-dd').format(DateTime.now());

    return handleApi(
      request: () => _getExpenseStatsDailyUseCase.execute(date: targetDate, sort: ExpenseSortType.paymentDate.serverCall),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        _selectExpenseStatsDailyList = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<bool> getNotificationList() async {
    return handleApi(
      request: () => _getNotificationListUseCase.execute(),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        _notificationList = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  ///월 별 지출 현황 가져오기.
  Future<bool> getExpenseStatsCalendar() async {
    return handleApi(
      request: () => _getExpenseStatsCalendarUseCase.execute(),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        _expenseStatsCalendar = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 내가 만든 미완료 정산과 내가 참여한 미완료 정산 리스트를 합침.
  Future<void> createPendingSettlements() async {
    await getCreatedSettlements();
    await getParticipatedSettlements();

    final created = _createdSettlements?.data ?? [];
    final participated = _participatedSettlements?.data ?? [];

    _pendingSettlements = [
      ...created,
      ...participated,
    ]..sort((a, b) => b.createdDate.compareTo(a.createdDate));

    notifyListeners();
  }

  ///일주일 소비 내역 가져오기
  Future<bool> getExpenseStatsWeek() async {
    final now = DateTime.now();

    final sunday = now.subtract(Duration(days: now.weekday % 7));
    final startDate = DateTime(sunday.year, sunday.month, sunday.day);

    final saturday = startDate.add(const Duration(days: 6));
    final endDate = DateTime(saturday.year, saturday.month, saturday.day);

    final requestDto = ExpensesListRequestDto(
      startDate: startDate,
      endDate: endDate,
      page: 0,
      size: 20,
    );

    return handleApi(
      request: () => _getExpensesListUseCase.execute(requestDto),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        _expenseWeek = data.data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  void clearErrorState() {
    _errorState = null;
  }

  void triggerTestError() {
    _errorState = ErrorState(
      title: '에러 테스트',
      message: '삭제하면 상대방의 소식을 받을 수 없으며, 다시 친구를 맺으려면\n새로 신청해야 합니다.',
      errorCode: 'TEST_ERROR',
    );
    notifyListeners();
  }
}