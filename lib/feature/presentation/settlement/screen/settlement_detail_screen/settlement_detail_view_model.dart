// settlement_detail_view_model.dart
import 'dart:async';
import 'dart:io';

import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/app_category.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/enum/payment_status_enum.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/participant_response_dto.dart';
import 'package:collection/collection.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/settlement_item_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/settlement_option_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/update_participant_status_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_image_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/model/create_settlement.dart';
import 'package:cash_log_app/feature/domain/model/modify_settlement.dart';
import 'package:cash_log_app/feature/domain/model/participants.dart';
import 'package:cash_log_app/feature/domain/model/settlement.dart';
import 'package:cash_log_app/feature/domain/use_case/get_friend_list_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_my_info_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_settlement_detail_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/update_participant_status_use_case.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' show basename;
import 'package:path_provider/path_provider.dart';

@injectable
class SettlementDetailViewModel extends ChangeNotifier {
  final UpdateParticipantStatusUseCase _updateParticipantStatusUseCase;
  final GetMyInfoUseCase _getMeUseCase;
  final GetFriendListUseCase _getFriendListUseCase;
  final GetSettlementDetailUseCase _getSettlementDetailUseCase;

  SettlementDetailViewModel(
      this._updateParticipantStatusUseCase,
      this._getMeUseCase,
      this._getFriendListUseCase,
      this._getSettlementDetailUseCase,
  );

  // 내친구 목록 담기
  FriendListResponseDto? _friendList;
  FriendListResponseDto? get friendList => _friendList;

  CreateSettlementResponseDto? _settlementDetail;
  CreateSettlementResponseDto? get settlementDetail => _settlementDetail;

  ModifySettlement? _initModifySettlement;
  ModifySettlement? get initModifySettlement => _initModifySettlement;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  UserResponseDto? _userInfo;
  UserResponseDto? get userInfo => _userInfo;

  // 임시 선택 (바텀시트 내부용) - uuid 기반으로 변경
  final Set<String> _tempSelectedFriendUuids = {};
  Set<String> get tempSelectedFriendUuids => Set.unmodifiable(_tempSelectedFriendUuids);

  // 확정된 선택 - uuid 기반으로 변경
  final Set<String> _selectedFriendUuids = {};
  Set<String> get selectedFriendUuids => Set.unmodifiable(_selectedFriendUuids);

  // 선택된 친구 리스트 반환
  List<FriendResponseDto> get selectedFriends {
    return _selectedFriendUuids
        .map((uuid) => _friendCache[uuid])
        .whereType<FriendResponseDto>()
        .toList();
  }

  Timer? _debounceTimer;

  List<FriendResponseDto> get tempSelectedFriends {
    return _tempSelectedFriendUuids
        .map((uuid) => _friendCache[uuid])
        .whereType<FriendResponseDto>()
        .toList();
  }

  final Map<String, FriendResponseDto> _friendCache = {};

  bool _isSearchLoading = false;
  bool get isSearchLoading => _isSearchLoading;

  // 임시 선택 (바텀시트 내부용)
  final Set<int> _tempSelectedFriendIndexes = {};
  Set<int> get tempSelectedFriendIndexes => Set.unmodifiable(_tempSelectedFriendIndexes);

  // 확정된 선택
  final Set<int> _selectedFriendIndexes = {};
  Set<int> get selectedFriendIndexes => Set.unmodifiable(_selectedFriendIndexes);

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  // 페이징 상태 추가
  int _friendCurrentPage = 0;
  bool _friendHasMore = true;
  bool _isFriendPagingLoading = false;
  bool get isFriendPagingLoading => _isFriendPagingLoading;

  bool isExpanded = false;
  int selectedTabIndex = 0;

  List<ParticipantResponseDto> get participantsWithoutMe {
    return (_settlementDetail?.participants ?? [])
        .where((p) => p.userId != _userInfo?.uuid)
        .toList();
  }

  void init(CreateSettlementResponseDto settlementDetail) async {
    _settlementDetail = settlementDetail;

    _selectedFriendUuids.clear();
    _selectedFriendUuids.addAll(
      (settlementDetail.participants ?? [])
          .map((p) => p.userId)
          .whereType<String>()
          .where((uuid) => uuid != settlementDetail.payerUserId),
    );

    // 참여자 정보로 캐시 미리 구성
    for (final participant in settlementDetail.participants ?? []) {
      _friendCache[participant.userId] = FriendResponseDto(
        id: participant.participantId,
        status: '',
        createdAt: '',
        user: UserResponseDto(
          uuid: participant.userId,
          nickname: participant.userName,
          phoneMasked: '',
          phone: '',
          role: '',
          status: '',
          profileImage: participant.userProfileImageUrl,
          isOnline: false,
          createdAt: DateTime.now(),
        ),
      );
    }

    await getMyInfo();
    await getFriendList();
    notifyListeners();
  }

  bool get isAllSettled {
    final participants = participantsWithoutMe;
    final paid = participants
        .where((p) => p.paymentStatus == PaymentStatus.PAID.serverKey)
        .length;
    return paid == participants.length && participants.isNotEmpty;
  }

  List<String> get tabLabels =>
      isAllSettled ? ['정산완료', '미정산'] : ['미정산', '정산완료'];

  List<int> get tabCounts {
    final participants = participantsWithoutMe;
    final paid = participants
        .where((p) => p.paymentStatus == PaymentStatus.PAID.serverKey)
        .length;
    final unpaid = participants.length - paid;
    return isAllSettled ? [paid, unpaid] : [unpaid, paid];
  }

  void toggleExpanded() {
    isExpanded = !isExpanded;
    notifyListeners();
  }

  void selectTab(int index) {
    selectedTabIndex = index;
    notifyListeners();
  }

  Future<bool> updateParticipantStatus(int participantId, bool isChangePaid) async {
    final String paymentStatus;
    if(isChangePaid) {
      paymentStatus = "PAID";
    }else {
      paymentStatus = "UNPAID";
    }
    UpdateParticipantStatusRequestDto requestDto = UpdateParticipantStatusRequestDto(
        paymentStatus: paymentStatus
    );
    return handleApi(
      request: () => _updateParticipantStatusUseCase.execute(participantId, requestDto),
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
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 친구 리스트 가져오기
  Future<bool> getFriendList({bool isLoadMore = false}) async {
    if (isLoadMore) {
      if (!_friendHasMore || _isFriendPagingLoading) return false;
      _friendCurrentPage++;
    } else {
      _friendCurrentPage = 0;
      _friendHasMore = true;
      _friendList = null;
    }

    return handleApi(
      request: () => _getFriendListUseCase.execute(
        page: _friendCurrentPage,
        size: 20,
      ),
      onLoadingStart: () {
        if (isLoadMore) {
          _isFriendPagingLoading = true;
        } else {
          _errorState = null;
        }
        notifyListeners();
      },
      onLoadingEnd: () {
        _isFriendPagingLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        if (isLoadMore) {
          final existing = _friendList?.data ?? [];
          _friendList = data.copyWith(data: [...existing, ...data.data]);
        } else {
          _friendList = data;
        }
        _friendHasMore = !data.isLast;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 바텀시트 열릴 때 임시값 초기화 (확정값으로)
  void initTempFriendSelection() {
    _tempSelectedFriendUuids.clear();
    _tempSelectedFriendUuids.addAll(
      _selectedFriendUuids.where((uuid) => uuid != _userInfo?.uuid),
    );

    for (final uuid in _tempSelectedFriendUuids) {
      if (!_friendCache.containsKey(uuid)) {
        final friend = _friendList?.data.firstWhereOrNull((f) => f.user.uuid == uuid);
        if (friend != null) _friendCache[uuid] = friend;
      }
    }

    notifyListeners();
  }

  /// 바텀시트 내부 토글 (임시)
  void toggleTempFriendSelection(String uuid) {
    if (_tempSelectedFriendUuids.contains(uuid)) {
      _tempSelectedFriendUuids.remove(uuid);
    } else {
      _tempSelectedFriendUuids.add(uuid);
      // 선택 시점에 객체를 캐시에 저장
      final friend = _friendList?.data.firstWhereOrNull((f) => f.user.uuid == uuid);
      if (friend != null) _friendCache[uuid] = friend;
    }
    notifyListeners();
  }

  /// 확인 버튼 눌렀을 때 확정
  void confirmFriendSelection() {
    _selectedFriendUuids.clear();
    _selectedFriendUuids.addAll(_tempSelectedFriendUuids);
    notifyListeners();
  }

  Future<bool> createModifySettlement() async {
    try {
      /// 1. 내 정보 가져오기
      final userInfo = await SecureStorage.getUserInfo();
      if(userInfo?.uuid == null) {
        return false;
      }

      List<SettlementImageResponseDto>? imageUrls = _settlementDetail?.settlementImages;

      /// 2. image MultiPart file List 생성 (기존 url → 다운로드 → MultipartFile)
      final multipartImages = await Future.wait(
        (imageUrls ?? []).map((image) async {
          final response = await http.get(Uri.parse(image.imageUrl));
          final tempDir = await getTemporaryDirectory();
          final originalName = basename(image.imageUrl); // ← url에서 파일명 추출
          final tempFile = File('${tempDir.path}/temp_$originalName');
          await tempFile.writeAsBytes(response.bodyBytes);
          return await MultipartFile.fromFile(
            tempFile.path,
            filename: originalName, // ← fbc6ab11-c31c-4f85-97b8-6da94.jpg 이런식
          );
        }),
      );

      final friends = selectedFriends;
      final total = _settlementDetail?.totalAmount ?? 0;
      final count = friends.length + 1;
      final owedAmount = (total / count).round();

      /// 3. 정산 참여 리스트 생성
      final me = Participants(
        nickname: userInfo!.nickname,
        userId: userInfo.uuid,
        owedAmount: owedAmount,
        paymentStatus: PaymentStatus.PAID.serverKey,
        imageUrl: userInfo.profileImage,
      );
      final others = friends.map((friend) => Participants(
        nickname: friend.user.nickname,
        userId: friend.user.uuid,
        owedAmount: owedAmount,
        paymentStatus: PaymentStatus.UNPAID.serverKey,
        imageUrl: friend.user.profileImage
      )).toList();
      final participants = [me, ...others];

      /// 4. Menu Item 객체 생성.
      final items = _settlementDetail?.settlementOption?.settlementItems?.map((e) => SettlementItemDto(
        name : e.name,
        price: e.price,
        quantity: e.quantity,
      )).toList() ?? [];

      _initModifySettlement = ModifySettlement(
          settlementId: _settlementDetail!.settlementId,
          modifyType: ModifySettlementType.participants,
          createSettlement: CreateSettlement(
            settlement: Settlement(
              settlementName: _settlementDetail?.settlementName,
              settlementCategory: _settlementDetail?.settlementCategory != null
                  ? AppCategory.fromServerKey(_settlementDetail!.settlementCategory!).serverKey
                  : null,
              payerUserId: _settlementDetail?.payerUserId,
              totalAmount: _settlementDetail?.totalAmount,
              paymentDate: _settlementDetail?.paymentDate,
              createdDate: _settlementDetail?.createdDate,
              dueDate: _settlementDetail?.dueDate,
              participants: participants,
              settlementOption: SettlementOptionDto(
                storeName: _settlementDetail?.settlementOption?.storeName,
                address: _settlementDetail?.settlementOption?.address,
                description: _settlementDetail?.settlementOption?.description,
                items: items,
              ),
            ),
            images: multipartImages,
          )
      );

      return true;
    }catch (e) {
      return false;
    }
  }

  Future<void> resetFriendSelectionFromDetail() async {
    if (_settlementDetail?.settlementId == null) return;
    await getSettlementDetail(_settlementDetail!.settlementId);
    _selectedFriendUuids.clear();
    _selectedFriendUuids.addAll(
      (_settlementDetail?.participants ?? [])
          .map((p) => p.userId)
          .whereType<String>()
          .where((uuid) => uuid != _settlementDetail?.payerUserId), // ← 본인 제외
    );
    notifyListeners();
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

  void onSearchChanged(String value) {
    _searchQuery = value;
    notifyListeners();

    _debounceTimer?.cancel();

    if (value.trim().isEmpty) {
      getFriendList();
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
        _friendList = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  void resetFriendList() {
    _searchQuery = '';
    _friendCurrentPage = 0;
    _friendHasMore = true;
    _friendList = null;
    _debounceTimer?.cancel();
    getFriendList();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }

  void clearErrorState() {
    _errorState = null;
  }
}