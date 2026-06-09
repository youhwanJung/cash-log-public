
import 'package:cash_log_app/core/common_widget/drop_down_menu/app_drop_down_menu.dart';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/app_category.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/expense_item_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_calendar_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/expense_stats_daily_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/parse_expense_response_dto.dart';
import 'package:cash_log_app/feature/domain/use_case/get_expense_detail_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_expense_stats_calendar_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_expense_stats_daily_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/modify_expense_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

@injectable
class ExpenseViewModel extends ChangeNotifier {
  final GetExpenseStatsCalendarUseCase _getExpenseStatsCalendarUseCase;
  final GetExpenseStatsDailyUseCase _getExpenseStatsDailyUseCase;
  final GetExpenseDetailUseCase _getExpenseDetailUseCase;
  final ModifyExpenseuseCase _modifyExpenseuseCase;

  DateTime? _selectedYearMonth;
  DateTime? get selectedYearMonth => _selectedYearMonth;

  AppCategory _selectedCategory = AppCategory.unclassified;
  AppCategory get selectedCategory => _selectedCategory;

  AppCategory _selectedDetailCategory = AppCategory.unclassified;
  AppCategory get selectedDetailCategory => _selectedDetailCategory;

  ExpenseStatsCalendarResponseDto? _expenseStatsCalendar;
  ExpenseStatsCalendarResponseDto? get expenseStatsCalendar => _expenseStatsCalendar;

  List<ExpenseStatsDailyResponseDto>? _selectExpenseStatsDailyList;
  List<ExpenseStatsDailyResponseDto>? get selectExpenseStatsDailyList => _selectExpenseStatsDailyList;

  List<ExpenseStatsDailyResponseDto>? _todayExpenseStatsList;
  List<ExpenseStatsDailyResponseDto>? get todayExpenseStatsList => _todayExpenseStatsList;

  ParseExpenseResponseDto? _expenseDetail;
  ParseExpenseResponseDto? get expenseDetail => _expenseDetail;

  int _expenseId = -1;

  DateTime? _selectedDate;
  DateTime? get selectedDate => _selectedDate;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  String _description = '';
  String get description => _description;

  bool _isTodaySortOpen = false;
  bool get isTodaySortOpen => _isTodaySortOpen;

  ExpenseSortType _selectedTodaySort = ExpenseSortType.paymentDate;
  ExpenseSortType get selectedTodaySort => _selectedTodaySort;

  // 초기값 저장용
  String _initialDescription = '';
  AppCategory _initialDetailCategory = AppCategory.unclassified;

  // 소비, 정산 생성 로딩
  bool _isModifyExpenseLoading = false;
  bool get isModifyExpenseLoading => _isModifyExpenseLoading;

  bool _isExpenseSortOpen = false;
  bool get isExpenseSortOpen => _isExpenseSortOpen;

  ExpenseSortType _selectedExpenseSort = ExpenseSortType.paymentDate;
  ExpenseSortType get selectedExpenseSort => _selectedExpenseSort;

  ExpenseViewModel(
      this._getExpenseStatsCalendarUseCase,
      this._getExpenseStatsDailyUseCase,
      this._getExpenseDetailUseCase,
      this._modifyExpenseuseCase,
  ) {
    _selectedYearMonth = DateTime.now();
    _selectedDate = DateTime.now();
  }

  // 데이터 업데이트 상황 관리 변수.
  DateTime? _lastUpdatedAt;
  bool _isRefreshing = false;
  bool get isRefreshing => _isRefreshing;

  // _selectedYearMonth 변수를 사용해서 2월 1일 ~ 2월 29일 로 표시.
  String get selectedYearMonthRange {
    if (_selectedYearMonth == null) return '';
    final year = _selectedYearMonth!.year;
    final month = _selectedYearMonth!.month;
    final lastDay = DateTime(year, month + 1, 0).day;
    return '$month월 1일 ~ $month월 $lastDay일';
  }

  // _selectedYearMonth 변수를 사용해서 2026-02 로 표시.
  String get selectedYearMonthString {
    if (_selectedYearMonth == null) return '';
    return '${_selectedYearMonth!.year}-${_selectedYearMonth!.month.toString().padLeft(2, '0')}';
  }

  // 업데이트 텍스트 상황별로 가져오기.
  String get lastUpdatedText {
    if (_isRefreshing) return '업데이트 중...';
    if (_lastUpdatedAt == null) return '방금 전 업데이트';
    final now = DateTime.now();
    final diff = now.difference(_lastUpdatedAt!);
    if (diff.inSeconds < 60) return '방금 전 업데이트';
    if (diff.inMinutes < 60) return '${diff.inMinutes}분 전 업데이트';
    return '${diff.inHours}시간 전 업데이트';
  }

  // 날짜 선택시 AppSectionTitle 8일 화요일 로 표시.
  String get selectedDateLabel {
    if (_selectedDate == null) return '';
    final weekdays = ['월', '화', '수', '목', '금', '토', '일'];
    final weekday = weekdays[_selectedDate!.weekday - 1];
    return '${_selectedDate!.day}일 $weekday요일';
  }

  // 오늘 날짜 전체 지출 필터링
  List<ExpenseStatsDailyResponseDto>? get filteredTodayExpenseStatsList {
    if (_todayExpenseStatsList == null) return null;
    if (_selectedCategory == AppCategory.unclassified) {
      return _todayExpenseStatsList;
    }
    return _todayExpenseStatsList!
        .where((e) => AppCategory.fromServerKey(e.category) == _selectedCategory)
        .toList();
  }

  // 메모 변경 여부
  bool get isDetailChanged =>
      _description != _initialDescription ||
          _selectedDetailCategory != _initialDetailCategory;

  final Set<String> _expandedDates = {};

  bool isDateExpanded(String date) => _expandedDates.contains(date);


  void toggleExpenseSort() {
    _isExpenseSortOpen = !_isExpenseSortOpen;
    notifyListeners();
  }

  void selectExpenseSort(ExpenseSortType sort) {
    _selectedExpenseSort = sort;
    getExpenseStatsDaily(date: _selectedDate != null
        ? DateFormat('yyyy-MM-dd').format(_selectedDate!)
        : null);
    notifyListeners();
  }

  void onDescriptionChanged(String value) {
    _description = value;
    notifyListeners();
  }

  void setSelectedMonth(DateTime date) async {
    _selectedYearMonth = date;
    await getExpenseStatsCalendar();
    notifyListeners();
  }

  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void selectCategory(AppCategory category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleDateExpanded(String date) {
    if (_expandedDates.contains(date)) {
      _expandedDates.remove(date);
    } else {
      _expandedDates.add(date);
    }
    notifyListeners();
  }

  void selectDetailCategory(AppCategory category) {
    _selectedDetailCategory = category;
    notifyListeners();
  }

  /// 데이터 패치 하기.
  Future<void> refresh() async {
    _isRefreshing = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    await getExpenseStatsCalendar();
    _lastUpdatedAt = DateTime.now();
    _isRefreshing = false;
    notifyListeners();
  }

  void toggleTodaySort() {
    _isTodaySortOpen = !_isTodaySortOpen;
    notifyListeners();
  }

  void selectTodaySort(ExpenseSortType sort) {
    _selectedTodaySort = sort;
    getTodayStatsDaily();
    notifyListeners();
  }

  ///월 별 지출 현황 가져오기.
  Future<bool> getExpenseStatsCalendar() async {
    final month = selectedYearMonthString;

    return handleApi(
      request: () => _getExpenseStatsCalendarUseCase.execute(month: month),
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

  void clearErrorState() {
    _errorState = null;
  }

  ///일 별 지출현황 가져오기.
  Future<bool> getExpenseStatsDaily({String? date}) async {
    final targetDate = date ?? DateFormat('yyyy-MM-dd').format(DateTime.now());

    return handleApi(
      request: () => _getExpenseStatsDailyUseCase.execute(date: targetDate, sort: _selectedExpenseSort.serverCall),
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

  ///오늘 자 소비 내역가져오기
  Future<bool> getTodayStatsDaily() async {
    final targetDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

    return handleApi(
      request: () => _getExpenseStatsDailyUseCase.execute(date: targetDate, sort: _selectedTodaySort.serverCall),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        _todayExpenseStatsList = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  ///expenseId로 디테일 정보 가져오기
  Future<bool> getExpenseDetail(int? expenseId) async {
    return handleApi(
      request: () => _getExpenseDetailUseCase.execute(expenseId: expenseId),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        if(expenseId != null) {
          _expenseId = expenseId;
        }
        _expenseDetail = data;
        _description = data.description ?? '';
        _initialDescription = _description;


        if (_expenseDetail?.category != null) {
          _selectedDetailCategory = AppCategory.fromServerKey(_expenseDetail!.category!);
        }
        _initialDetailCategory = _selectedDetailCategory;

        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 소비 내역 수정하기
  Future<bool> modifyExpense() async {
    if (_expenseDetail == null) {
      return false;
    }
    return handleApi(
      request: () => _modifyExpenseuseCase.execute(
        _expenseId,
        CreateExpenseRequestDto(
          expense: ExpenseRequestDto(
            storeName: _expenseDetail?.storeName ?? "",
            businessNumber: _expenseDetail?.businessNumber ?? "",
            address: _expenseDetail?.address ?? "",
            totalAmount: _expenseDetail?.totalAmount ?? 0,
            paymentDate: _expenseDetail?.paymentDate ?? "",
            category: _selectedDetailCategory.serverKey,
            description: _description,
            items: _expenseDetail?.items.map((e) {
                  return ExpenseItemRequestDto(
                    name: e.name,
                    price: e.price,
                    quantity: e.quantity,
                    itemTotal: e.totalPrice,
                  );
                }).toList() ??
                [],
          ),
        ),
      ),
      onLoadingStart: () {
        _isModifyExpenseLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isModifyExpenseLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }
}