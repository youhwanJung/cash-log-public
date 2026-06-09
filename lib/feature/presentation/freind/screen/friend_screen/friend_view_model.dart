import 'dart:async';

import 'package:cash_log_app/core/common_widget/drop_down_menu/app_drop_down_menu.dart';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/cancel_friend_request_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/accept_friend_request_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/delete_friend_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_friend_list_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_friend_reqeust_list_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_friend_responses_list_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/reject_friend_request_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@injectable
class FriendViewModel extends ChangeNotifier {
  final GetFriendListUseCase _getFriendListUseCase;
  final GetFriendResponsesListUseCase _getFriendResponsesListUseCase;
  final GetFriendReqeustListUseCase _getFriendReqeustListUseCase;
  final AcceptFriendRequestUseCase _acceptFriendRequestUseCase;
  final RejectFriendRequestUseCase _rejectFriendRequestUseCase;
  final CancelFriendRequestUseCase _cancelFriendRequestUseCase;
  final DeleteFriendUseCase _deleteFriendUseCase;

  FriendViewModel(
      this._getFriendListUseCase,
      this._getFriendResponsesListUseCase,
      this._getFriendReqeustListUseCase,
      this._acceptFriendRequestUseCase,
      this._rejectFriendRequestUseCase,
      this._cancelFriendRequestUseCase,
      this._deleteFriendUseCase,
  );

  Timer? _debounceTimer;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  FriendListResponseDto? _friendList;
  FriendListResponseDto? get friendList => _friendList;

  FriendListResponseDto? _searchFriendList;
  FriendListResponseDto? get searchFriendList => _searchFriendList;

  FriendListResponseDto? _responseFriendList;
  FriendListResponseDto? get responseFriendList => _responseFriendList;

  FriendListResponseDto? _requestFriendList;
  FriendListResponseDto? get requestFriendList => _requestFriendList;

  FriendSortType _selectedSortType = FriendSortType.nickname;
  FriendSortType get selectedSortType => _selectedSortType;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  bool _isSearchLoading = false;
  bool get isSearchLoading => _isSearchLoading;

  int selectedTabIndex = 0; //선택한 탭바 인덱스.
  bool isFriendFilterOpen = false; //전체 친구 필터 드롭박스 상태

  final Map<int, int> _friendAmounts = {}; // 친구가 갚아야할 돈
  Map<int, int> get friendAmounts => _friendAmounts;

  bool _isSortedByNameAsc = true; // true: 오름차순(ㄱ→ㅎ), false: 내림차순(ㅎ→ㄱ)

  String _friendSearchQuery = ''; // 친구 이름 검색.
  String get friendSearchQuery => _friendSearchQuery;

  bool get isSortedByNameAsc => _isSortedByNameAsc;


  int _currentPage = 0;
  bool _hasMore = true;
  bool get hasMore => _hasMore;
  bool _isPagingLoading = false;
  bool get isPagingLoading => _isPagingLoading;

  int _requestCurrentPage = 0;
  bool _requestHasMore = true;
  bool _isRequestPagingLoading = false;
  bool get isRequestPagingLoading => _isRequestPagingLoading;

  int _responseCurrentPage = 0;
  bool _responseHasMore = true;
  bool _isResponsePagingLoading = false;
  bool get isResponsePagingLoading => _isResponsePagingLoading;

  bool _isFriendLoading = false;
  bool get isFriendLoading => _isFriendLoading;

  bool _isResponseLoading = false;
  bool get isResponseLoading => _isResponseLoading;

  bool _isRequestLoading = false;
  bool get isRequestLoading => _isRequestLoading;

  bool get hasUnreadResponses => _responseFriendList?.hasUnread ?? false;

  // friendList getter를 정렬 적용된 버전으로
  List<FriendResponseDto> get sortedFriendList {
    final list = _friendList?.data ?? [];
    final filtered = _friendSearchQuery.isEmpty
        ? list
        : list.where((f) =>
    f.user.nickname.contains(_friendSearchQuery) ||
        f.user.phoneMasked.contains(_friendSearchQuery),
    ).toList();

    return [...filtered]..sort((a, b) {
      final nameA = a.user.nickname;
      final nameB = b.user.nickname;
      return _isSortedByNameAsc
          ? nameA.compareTo(nameB)
          : nameB.compareTo(nameA);
    });
  }

  // 추가
  void selectSortType(FriendSortType sortType) {
    _selectedSortType = sortType;
    getFriendList();
    notifyListeners();
  }

  /// 친구 금액 변경
  void updateFriendAmount(int friendId, int amount) {
    _friendAmounts[friendId] = amount;
    notifyListeners();
  }

  void onFriendSearchChanged(String value) {
    _friendSearchQuery = value;
    notifyListeners();
  }

  void onSearchChanged(String value) {
    _searchQuery = value;
    notifyListeners();

    _debounceTimer?.cancel();

    if (value.trim().isEmpty) {
      _searchFriendList = null;
      _isSearchLoading = false;
      notifyListeners();
      return;
    }

    _isSearchLoading = true;
    notifyListeners();

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      searchMyFriend(value);
    });
  }

  Future<bool> searchMyFriend(String keyword) async {
    return handleApi(
      request: () => _getFriendListUseCase.execute(keyword: keyword),
      onLoadingStart: () {
        _isSearchLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isSearchLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        _searchFriendList = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 전체 필터 드롭박스 열림 닫힘 상태 변경하기
  void toggleFriendFilter() {
    isFriendFilterOpen = !isFriendFilterOpen;
    notifyListeners();
  }

  ///탭바 인덱스 변경하기
  void changeTab(int index) {
    selectedTabIndex = index;
    notifyListeners();

    switch (index) {
      case 0:
        _searchQuery = '';
        _searchFriendList = null;
        getFriendList();
      case 1:
        getFriendRequestList();
      case 2:
        getFriendResponsesList();
    }
  }

  /// 친구 리스트 가져오기
  Future<bool> getFriendList({bool isLoadMore = false}) async {
    if (isLoadMore) {
      if (!_hasMore || _isPagingLoading) return false;
      _currentPage++;
    } else {
      _currentPage = 0;
      _hasMore = true;
      _friendList = null;
    }

    return handleApi(
      request: () => _getFriendListUseCase.execute(page: _currentPage, size: 20, sort: FriendSortType.nickname.serverCall),
      onLoadingStart: () {
        if (isLoadMore) {
          _isPagingLoading = true;
        } else {
          _isFriendLoading = true; // 추가
          _errorState = null;
        }
        notifyListeners();
      },
      onLoadingEnd: () {
        _isPagingLoading = false;
        _isFriendLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        if (isLoadMore) {
          final existing = _friendList?.data ?? [];
          _friendList = data.copyWith(data: [...existing, ...data.data]);
        } else {
          _friendList = data;
        }
        _hasMore = data.data.length >= 20; // 받아온 데이터가 size보다 작으면 마지막 페이지
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 요청 받은 친구 리스트 가져오기
  Future<bool> getFriendResponsesList({bool isLoadMore = false}) async {
    if (isLoadMore) {
      if (!_responseHasMore || _isResponsePagingLoading) return false;
      _responseCurrentPage++;
    } else {
      _responseCurrentPage = 0;
      _responseHasMore = true;
      _responseFriendList = null;
    }

    return handleApi(
      request: () => _getFriendResponsesListUseCase.execute(
        page: _responseCurrentPage,
        size: 20,
      ),
      onLoadingStart: () {
        if (isLoadMore) {
          _isResponsePagingLoading = true;
        } else {
          _errorState = null;
        }
        notifyListeners();
      },
      onLoadingEnd: () {
        _isResponsePagingLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        if (isLoadMore) {
          final existing = _responseFriendList?.data ?? [];
          _responseFriendList = data.copyWith(data: [...existing, ...data.data]);
        } else {
          _responseFriendList = data;
        }
        _responseHasMore = data.data.length >= 20;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 요청 한 친구 리스트 가져오기.
  Future<bool> getFriendRequestList({bool isLoadMore = false}) async {
    if (isLoadMore) {
      if (!_requestHasMore || _isRequestPagingLoading) return false;
      _requestCurrentPage++;
    } else {
      _requestCurrentPage = 0;
      _requestHasMore = true;
      _requestFriendList = null;
    }

    return handleApi(
      request: () => _getFriendReqeustListUseCase.execute(
        page: _requestCurrentPage,
        size: 20,
      ),
      onLoadingStart: () {
        if (isLoadMore) {
          _isRequestPagingLoading = true;
        } else {
          _errorState = null;
        }
        notifyListeners();
      },
      onLoadingEnd: () {
        _isRequestPagingLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        if (isLoadMore) {
          final existing = _requestFriendList?.data ?? [];
          _requestFriendList = data.copyWith(data: [...existing, ...data.data]);
        } else {
          _requestFriendList = data;
        }
        _requestHasMore = data.data.length >= 20;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 받은 친구 요청 수락하기
  Future<bool> acceptFriendRequest(int id) async {
    return handleApi(
      request: () => _acceptFriendRequestUseCase.execute(id),
      onLoadingStart: () {
        _errorState = null;
      },
      onLoadingEnd: () async {
        notifyListeners();
      },
      onSuccess: (data) async {
        await getFriendResponsesList();
        await getFriendList();
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 받은 친구 요청 거절하기
  Future<bool> rejectFriendRequest(int id) async {
    return handleApi(
      request: () => _rejectFriendRequestUseCase.execute(id),
      onLoadingStart: () {
        _errorState = null;
      },
      onLoadingEnd: () async {
        notifyListeners();
      },
      onSuccess: (data) async {
        await getFriendResponsesList();
        await getFriendList();
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 친구 삭제하기
  Future<bool> deleteFriend(int id) async {
    return handleApi(
      request: () => _deleteFriendUseCase.execute(id),
      onLoadingStart: () {
        _errorState = null;
      },
      onLoadingEnd: () async {
        notifyListeners();
      },
      onSuccess: (data) async {
        await getFriendResponsesList();
        await getFriendList();
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  void clearErrorState() {
    _errorState = null;
  }

  Future<bool> cancelFriendRequest(int? requestId) async {
    if(requestId == null) {
      return false;
    }
    return handleApi(
      request: () => _cancelFriendRequestUseCase.execute(requestId),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        await getFriendRequestList();
        await getFriendList();
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}