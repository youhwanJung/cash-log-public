// settlement_detail_view_model.dart
import 'package:cash_log_app/core/common_widget/drop_down_menu/app_drop_down_menu.dart';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/enum/settlement_status.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/use_case/get_create_settlements_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_my_info_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_participated_settlements_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_settlement_detail_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/search_settlements_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/settlement_confirm_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:url_launcher/url_launcher.dart';


@injectable
class SettlementViewModel extends ChangeNotifier {
  final GetMyInfoUseCase _getMeUseCase;
  final GetCreateSettlementsUseCase _getCreateSettlementsUseCase;
  final GetParticipatedSettlementsUseCase _getParticipatedSettlementsUseCase;
  final GetSettlementDetailUseCase _getSettlementDetailUseCase;
  final SearchSettlementsUseCase _searchSettlementsUseCase;
  final SettlementConfirmUseCase _settlementConfirmUseCase;

  SettlementViewModel(
      this._getMeUseCase,
      this._getCreateSettlementsUseCase,
      this._getParticipatedSettlementsUseCase,
      this._getSettlementDetailUseCase,
      this._searchSettlementsUseCase,
      this._settlementConfirmUseCase,
  );

  bool _didLaunchExternal = false;

  int _selectedTabIndex = 0;
  int get selectedTabIndex => _selectedTabIndex;

  int _selectedChipIndex = 0;
  int get selectedChipIndex => _selectedChipIndex;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  SettlementListResponseDto? _createdSettlements;
  SettlementListResponseDto? get createdSettlements => _createdSettlements;

  SettlementListResponseDto? _participatedSettlements;
  SettlementListResponseDto? get participatedSettlements => _participatedSettlements;

  CreateSettlementResponseDto? _settlementDetail;
  CreateSettlementResponseDto? get settlementDetail => _settlementDetail;

  bool get hasUnreadParticipated => _participatedSettlements?.hasUnread ?? false;

  UserResponseDto? _userInfo;
  UserResponseDto? get userInfo => _userInfo;

  bool _isSettlementConfirmLoading = false;
  bool get isSettlementConfirmLoading => _isSettlementConfirmLoading;

  int _createdCurrentPage = 0;
  bool _createdHasMore = true;
  bool _isCreatedPagingLoading = false;
  bool get isCreatedPagingLoading => _isCreatedPagingLoading;

  int _participatedCurrentPage = 0;
  bool _participatedHasMore = true;
  bool _isParticipatedPagingLoading = false;
  bool get isParticipatedPagingLoading => _isParticipatedPagingLoading;

  bool _isSortFilterOpen = false;
  bool get isSortFilterOpen => _isSortFilterOpen;

  SettlementSortType _selectedSortType = SettlementSortType.createAt;
  SettlementSortType get selectedSortType => _selectedSortType;

  int? _pendingSettlementId; // 외부 앱 갔다올 때 대기중인 정산 ID
  int? get pendingSettlementId => _pendingSettlementId;

  List<SettlementResponseDto> get allItems {
    final created = _createdSettlements?.data ?? [];
    final participated = _participatedSettlements?.data ?? [];
    return [...created, ...participated];
  }

  // 현재 탭 기준 리스트
  List<SettlementResponseDto> get currentList {
    final data = _selectedTabIndex == 0
        ? _createdSettlements?.data
        : _participatedSettlements?.data;
    return data ?? [];
  }

  SettlementStatus? get _currentStatus {
    switch (_selectedChipIndex) {
      case 1: return SettlementStatus.pending;
      case 2: return SettlementStatus.completed;
      default: return null; // 전체
    }
  }

  void init() {
    fetch();
  }

  Future<void> fetch() async {
    // 초기화
    _createdCurrentPage = 0;
    _createdHasMore = true;
    _participatedCurrentPage = 0;
    _participatedHasMore = true;

    await Future.wait([
      getCreatedSettlements(),
      getParticipatedSettlements(),
      getMyInfo(),
    ]);
  }

  void changeTab(int index) {
    _selectedTabIndex = index;
    _selectedChipIndex = 0;
    notifyListeners();
    fetch();
  }

  void selectChip(int index) {
    _selectedChipIndex = index;
    notifyListeners();
    fetch();
  }

  void toggleSortFilter() {
    _isSortFilterOpen = !_isSortFilterOpen;
    notifyListeners();
  }

  void selectSortType(SettlementSortType type) {
    _selectedSortType = type;
    _isSortFilterOpen = false;
    fetch();
    notifyListeners();
  }

  Future<bool> getCreatedSettlements({bool isLoadMore = false}) async {
    if (isLoadMore) {
      if (!_createdHasMore || _isCreatedPagingLoading) return false;
      _createdCurrentPage++;
    } else {
      _createdCurrentPage = 0;
      _createdHasMore = true;
      _createdSettlements = null;
    }

    return handleApi(
      request: () => _getCreateSettlementsUseCase.execute(
        status: _currentStatus,
        page: _createdCurrentPage,
        size: 20,
        sortName: _selectedSortType.serverCall,
        sortDir: 'DESC'
      ),
      onLoadingStart: () {
        if (isLoadMore) {
          _isCreatedPagingLoading = true;
        } else {
          _isLoading = true;
          _errorState = null;
        }
        notifyListeners();
      },
      onLoadingEnd: () {
        _isCreatedPagingLoading = false;
        _isLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        if (isLoadMore) {
          final existing = _createdSettlements?.data ?? [];
          _createdSettlements = data.copyWith(data: [...existing, ...data.data]);
        } else {
          _createdSettlements = data;
        }
        _createdHasMore = !data.isLast;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<bool> getParticipatedSettlements({bool isLoadMore = false}) async {
    if (isLoadMore) {
      if (!_participatedHasMore || _isParticipatedPagingLoading) return false;
      _participatedCurrentPage++;
    } else {
      _participatedCurrentPage = 0;
      _participatedHasMore = true;
      _participatedSettlements = null;
    }

    return handleApi(
      request: () => _getParticipatedSettlementsUseCase.execute(
        status: _currentStatus,
        page: _participatedCurrentPage,
        size: 20,
        sortName: _selectedSortType.serverCall,
        sortDir: 'DESC'
      ),
      onLoadingStart: () {
        if (isLoadMore) {
          _isParticipatedPagingLoading = true;
        } else {
          _errorState = null;
        }
        notifyListeners();
      },
      onLoadingEnd: () {
        _isParticipatedPagingLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        if (isLoadMore) {
          final existing = _participatedSettlements?.data ?? [];
          _participatedSettlements = data.copyWith(data: [...existing, ...data.data]);
        } else {
          _participatedSettlements = data;
        }
        _participatedHasMore = !data.isLast;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<List<SettlementResponseDto>> fetchAllForSearch() async {
    await Future.wait([
      getCreatedSettlements(),
      getParticipatedSettlements(),
    ]);
    return allItems;
  }

  void clearErrorState() {
    _errorState = null;
  }


  void setPendingSettlementId(int id) {
    _pendingSettlementId = id;
  }

  void clearPendingSettlementId() {
    _pendingSettlementId = null;
  }

  ///settlementId로 디테일 정보 가져오기
  Future<bool> getSettlementDetail(int settlementId) async {
    return handleApi(
      request: () => _getSettlementDetailUseCase.execute(settlementId),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        _settlementDetail = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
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

  Future<bool> settlementConfirm(int settlementId) async {
    return handleApi(
      request: () => _settlementConfirmUseCase.execute(settlementId),
      onLoadingStart: () {
        _isSettlementConfirmLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isSettlementConfirmLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        fetch();
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<void> useKakaoSettlementService() async {
    final appUri = Uri.parse('kakaopay://');
    final webUri = Uri.parse('https://link.kakaopay.com/__/vBfAzxD');
    _didLaunchExternal = true;
    if (await canLaunchUrl(appUri)) {
      await launchUrl(appUri, mode: LaunchMode.externalApplication);
    } else {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> useTossSettlementService() async {
    final appUri = Uri.parse('supertoss://');
    final webUri = Uri.parse('https://toss.im');
    _didLaunchExternal = true;
    if (await canLaunchUrl(appUri)) {
      await launchUrl(appUri, mode: LaunchMode.externalApplication);
    } else {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    }
  }

  bool consumeDidLaunchExternal() {
    final val = _didLaunchExternal;
    _didLaunchExternal = false;
    return val;
  }
}