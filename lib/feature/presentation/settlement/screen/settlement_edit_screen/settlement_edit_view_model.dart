import 'dart:async';
import 'dart:io';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/core/util/logger.dart';
import 'package:cash_log_app/enum/payment_status_enum.dart';
import 'package:collection/collection.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_settlement_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/parse_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/participant_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/settlement_item_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/settlement_option_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/settlement_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/parse_expense_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/data/mapper/parse_expense_mapper.dart';
import 'package:cash_log_app/feature/domain/model/create_settlement.dart';
import 'package:cash_log_app/feature/domain/model/modify_settlement.dart';
import 'package:cash_log_app/feature/domain/model/participants.dart';
import 'package:cash_log_app/feature/domain/model/settlement.dart';
import 'package:cash_log_app/feature/domain/use_case/get_friend_list_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_my_info_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/parse_expense_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/update_settlement_use_case.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:injectable/injectable.dart';
import 'package:cash_log_app/core/permission/permission_helper.dart';
import 'package:cash_log_app/core/util/app_category.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_from_screen/expense_from_view_model.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' show basename;
import 'package:path_provider/path_provider.dart';

@injectable
class SettlementEditViewModel extends ChangeNotifier {
  final GetMyInfoUseCase _getMeUseCase;
  final GetFriendListUseCase _getFriendListUseCase;
  final ParseExpenseUseCase _parseExpenseUseCase;
  final UpdateSettlementUseCase _updateSettlementUseCase;

  SettlementEditViewModel(
      this._getMeUseCase,
      this._getFriendListUseCase,
      this._parseExpenseUseCase,
      this._updateSettlementUseCase,
  );


  // Image picker
  final ImagePicker _picker = ImagePicker();

  // Images
  final List<File> _images = [];
  List<File> get images => List.unmodifiable(_images);

  // 초기 URL 이미지 (mock 데이터에서)
  final List<String> _initialImageUrls = [];
  List<String> get initialImageUrls => List.unmodifiable(_initialImageUrls);

  // 소비 타입 저장
  ExpenseType? _expenseType;
  ExpenseType? get expenseType => _expenseType;

  // 기본정보 expense 활성화 여부 상태
  bool _isBasicInfoExpanded = true;
  bool get isBasicInfoExpanded => _isBasicInfoExpanded;

  Timer? _debounceTimer;

  // 내친구 목록 담기
  FriendListResponseDto? _friendList;
  FriendListResponseDto? get friendList => _friendList;

  // 기본정보 (선택) expense 활성화 여부 상태
  bool _isOptionalInfoExpanded = false;
  bool get isOptionalInfoExpanded => _isOptionalInfoExpanded;

  // 카테고리 선택 인덱스값
  AppCategory _selectedCategory = AppCategory.unclassified;
  AppCategory get selectedCategory => _selectedCategory;

  //정산 마감 날짜 저장
  DateTime? _settlementDueDate;
  DateTime? get settlementDueDate => _settlementDueDate;

  // 페이징 상태 추가
  int _friendCurrentPage = 0;
  bool _friendHasMore = true;
  bool _isFriendPagingLoading = false;
  bool get isFriendPagingLoading => _isFriendPagingLoading;

  // OCR 로딩.
  bool _isOcrLoading = false;
  bool get isOcrLoading => _isOcrLoading;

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

  List<FriendResponseDto> get tempSelectedFriends {
    return _tempSelectedFriendUuids
        .map((uuid) => _friendCache[uuid])
        .whereType<FriendResponseDto>()
        .toList();
  }

  final Map<String, FriendResponseDto> _friendCache = {};


  bool _isSearchLoading = false;
  bool get isSearchLoading => _isSearchLoading;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  CreateSettlementResponseDto? _settlementDetail;
  CreateSettlementResponseDto? get settlementDetail => _settlementDetail;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  UserResponseDto? _userInfo;
  UserResponseDto? get userInfo => _userInfo;

  List<SettlementItemDto>? _parsedItems;
  List<SettlementItemDto>? get parsedItems => _parsedItems;

  String get initialTitle => _settlementDetail?.settlementName ?? '';
  String get initialAmount => (_settlementDetail?.totalAmount ?? 0).toString();
  String get initialStoreName => _settlementDetail?.settlementOption?.storeName ?? '';
  String get initialDate => _settlementDetail?.createdDate != null
      ? '${_settlementDetail!.createdDate!.year}-'
      '${_settlementDetail!.createdDate!.month.toString().padLeft(2, '0')}-'
      '${_settlementDetail!.createdDate!.day.toString().padLeft(2, '0')}'
      : '';
  String get initialBusinessNumber => _settlementDetail?.settlementOption?.businessNumber ?? '';
  String get initialAddress => _settlementDetail?.settlementOption?.address ?? '';

  bool get hasSettledMembers =>
      (_settlementDetail?.participants ?? [])
          .where((p) => p.userId != _settlementDetail?.payerUserId)
          .any((p) => p.paymentStatus.toUpperCase() == 'PAID');

// DateTime 변환 getter
  DateTime? get parsedPaymentDateTime {
    final date = _parsedPaymentDate ?? _settlementDetail?.paymentDate?.toIso8601String();
    if (date == null || date.isEmpty) return null;
    try {
      return DateTime.parse(date);
    } catch (_) {
      return null;
    }
  }

  ModifySettlement? _initModifySettlement;
  ModifySettlement? get initModifySettlement => _initModifySettlement;

  // OCR 원천 텍스트 블럭을 담고있음.
  List<RecognizedText> _recognizedTexts = [];
  List<RecognizedText> get recognizedTexts => _recognizedTexts;

  // parse api 호출을 위해, RequestDto 생성.
  ParseExpenseRequestDto? _parseExpenseRequestDto;
  ParseExpenseRequestDto? get parseExpenseRequestDto => _parseExpenseRequestDto;

  // parse api 호출 후, 화면에 ocr 정제된 데이터를 보여주기 위해 객체에 담아둠.
  ParseExpenseResponseDto? _parseExpenseResponseDto;
  ParseExpenseResponseDto? get parseExpenseResponseDto => _parseExpenseResponseDto;

  bool _isUpdateSettlementLoading = false;
  bool get isUpdateSettlementLoading => _isUpdateSettlementLoading;

  // OCR 전처리 로딩
  bool _isParseExpenseLoading = false;
  bool get isParseExpenseLoading => _isParseExpenseLoading;

  String? _parsedAmount;
  String? _parsedStoreName;
  String? _parsedPaymentDate;
  String? _parsedBusinessNumber;
  String? _parsedAddress;

  String? get parsedAmount => _parsedAmount;
  String? get parsedStoreName => _parsedStoreName;
  String? get parsedPaymentDate => _parsedPaymentDate;
  String? get parsedBusinessNumber => _parsedBusinessNumber;
  String? get parsedAddress => _parsedAddress;

  void onPaymentDateChanged(String value) {
    _parsedPaymentDate = value;
    notifyListeners();
  }

  /// Init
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
      if (participant.userId == settlementDetail.payerUserId) continue;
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

    if(_settlementDetail?.settlementCategory != null) {
      _selectedCategory = AppCategory.fromServerKey(_settlementDetail!.settlementCategory!);
    }

    _parsedPaymentDate = settlementDetail.paymentDate?.toIso8601String();

    _images.clear();
    if ((settlementDetail.settlementImages ?? []).isNotEmpty) {
      final imageFiles = await Future.wait(
        (settlementDetail.settlementImages ?? []).map((image) async {
          final response = await http.get(Uri.parse(image.imageUrl));
          if (response.bodyBytes.isEmpty) return null;
          final tempDir = await getTemporaryDirectory();
          final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
          final tempFile = File('${tempDir.path}/$fileName');
          await tempFile.writeAsBytes(response.bodyBytes);
          return tempFile;
        }),
      );
      _images.addAll(imageFiles.whereType<File>()); // null 필터링
      appLog('images count: ${_images.length}');
      for (final f in _images) {
        appLog('file: ${f.path}, exists: ${await f.exists()}');
      }
      // await runOcrAll();
    }

    await getMyInfo();
    await getFriendList();

    notifyListeners();
  }


  /// 기본 정보 영역 토글
  void toggleBasicInfo() {
    _isBasicInfoExpanded = !_isBasicInfoExpanded;
    notifyListeners();
  }
  /// 기본(선택) 정보 영역 토글
  void toggleOptionalInfo() {
    _isOptionalInfoExpanded = !_isOptionalInfoExpanded;
    notifyListeners();
  }

  /// 갤러리에서 이미지 선택 → 크롭 화면으로 넘길 파일 반환
  Future<File?> pickImageFromGallery() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return null;
    return File(picked.path);
  }

  /// 카메라로 촬영 → 크롭 화면으로 넘길 파일 반환
  Future<File?> pickImageFromCamera() async {
    final granted = await PermissionHelper.checkCameraPermission(
      onPermanetlyDenied: () async {
        await openAppSettings();
      },
    );
    if (!granted) return null;

    final XFile? picked = await _picker.pickImage(source: ImageSource.camera);
    if (picked == null) return null;
    return File(picked.path);
  }

  /// 크롭된 이미지 추가
  void addCroppedImage(File croppedFile) {
    _images.add(croppedFile);
    runOcrAll();
    notifyListeners();
  }

  /// 이미지 삭제
  void removeImage(int index) {
    _images.removeAt(index);
    notifyListeners();
    if (_images.isNotEmpty) {
      runOcrAll();
    } else {
      _recognizedTexts = [];
      notifyListeners();
    }
  }

  /// 카테고리 인덱스 설정 함수.
  void selectCategory(AppCategory category) {
    _selectedCategory = category;
    notifyListeners();
  }

  /// 정산 마감날짜 설정 함수.
  void setSettlementDueDate(DateTime date) {
    _settlementDueDate = date;
    notifyListeners();
  }

  /// 바텀시트 열릴 때 임시값 초기화 (확정값으로)
  void initTempFriendSelection() {
    _tempSelectedFriendUuids.clear();
    _tempSelectedFriendUuids.addAll(
      _selectedFriendUuids.where((uuid) => uuid != _settlementDetail?.payerUserId),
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

  void removeSelectedFriend(String uuid) {
    _selectedFriendUuids.remove(uuid);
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

  Future<bool> createModifySettlement({
    required String title,
    required String amount,
    required String storeName,
    required String date,
    required String businessNumber,
    required String address,
  }) async {
    try {
      final userInfo = await SecureStorage.getUserInfo();
      if (userInfo?.uuid == null) return false;

      final multipartImages = await Future.wait(
        _images.map((file) async {
          final uniqueName = '${DateTime.now().millisecondsSinceEpoch}_${basename(file.path)}';
          return await MultipartFile.fromFile(
              file.path,
              filename: uniqueName
          );
        }),
      );


      final friends = selectedFriends;
      final total = int.tryParse(amount) ?? _settlementDetail?.totalAmount ?? 0;
      final count = friends.length + 1;
      final owedAmount = (total / count).round();

      final me = Participants(
        nickname: userInfo!.nickname,
        userId: userInfo.uuid,
        owedAmount: owedAmount,
        paymentStatus: PaymentStatus.PAID.serverKey,
        imageUrl: userInfo.profileImage
      );
      final others = friends.map((friend) => Participants(
        nickname: friend.user.nickname,
        userId: friend.user.uuid,
        owedAmount: owedAmount,
        paymentStatus: PaymentStatus.UNPAID.serverKey,
        imageUrl: friend.user.profileImage
      )).toList();
      final participants = [me, ...others];

      final items = _parsedItems ?? _settlementDetail?.settlementOption?.settlementItems?.map((e) => SettlementItemDto(
        name: e.name,
        price: e.price,
        quantity: e.quantity,
      )).toList() ?? [];

      DateTime? parsedDate;
      try {
        parsedDate = DateTime.parse(date);
      } catch (_) {
        parsedDate = _settlementDetail?.createdDate;
      }

      print("${_parsedPaymentDate} createModifySettlement");

      _initModifySettlement = ModifySettlement(
        settlementId: _settlementDetail!.settlementId,
        modifyType: ModifySettlementType.full,
        createSettlement: CreateSettlement(
          settlement: Settlement(
            settlementName: title.isEmpty ? _settlementDetail?.settlementName : title,
            settlementCategory: _selectedCategory.serverKey,
            payerUserId: _settlementDetail?.payerUserId,
            totalAmount: total,
            createdDate: parsedDate,
            paymentDate: DateTime.tryParse(_parsedPaymentDate ?? ''),
            dueDate: _settlementDetail?.dueDate,
            participants: participants,
            settlementOption: SettlementOptionDto(
              storeName: storeName.isEmpty ? _settlementDetail?.settlementOption?.storeName : storeName,
              address: address.isEmpty ? _settlementDetail?.settlementOption?.address : address,
              description: _settlementDetail?.settlementOption?.description,
              businessNumber: businessNumber,
              items: items,
            ),
          ),
          images: multipartImages,
        ),
      );

      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateSettlement({
    required String title,
    required String amount,
    required String storeName,
    required String date,
    required String businessNumber,
    required String address,
  }) async {
    try {
      final userInfo = await SecureStorage.getUserInfo();
      if (userInfo?.uuid == null) return false;
      if (_settlementDetail?.settlementId == null) return false;

      final multipartImages = await Future.wait(
        _images.map((file) async {
          final uniqueName = '${DateTime.now().millisecondsSinceEpoch}_${basename(file.path)}.jpg';
          return await MultipartFile.fromFile(
              file.path,
              filename: uniqueName
          );
        }),
      );

      print("${_parsedPaymentDate} updateSettlement");

      final participants = _settlementDetail?.participants?.map((p) => ParticipantRequestDto(
        userId: p.userId,
        owedAmount: p.owedAmount,
        paymentStatus: p.paymentStatus,
      )).toList();

      SettlementOptionDto optionDto = SettlementOptionDto(
        storeName: storeName,
        address: address,
        description: _settlementDetail?.settlementOption?.description,
        businessNumber: businessNumber,
        items: _parsedItems ?? _settlementDetail?.settlementOption?.settlementItems?.map((p) => SettlementItemDto(
              name: p.name,
              quantity: p.quantity,
              price: p.price
        )).toList()
      );

      final requestDto = CreateSettlementRequestDto(
        settlement: SettlementRequestDto(
          settlementName: title.isEmpty ? _settlementDetail?.settlementName : title,
          settlementCategory: _selectedCategory.serverKey,
          payerUserId: _settlementDetail?.payerUserId,
          totalAmount: _settlementDetail?.totalAmount,
          createdDate: _settlementDetail?.createdDate,
          paymentDate: DateTime.tryParse(_parsedPaymentDate ?? ''),
          dueDate: _settlementDetail?.dueDate,
          participants: participants,
          settlementOption: optionDto,
        ),
        images: multipartImages,
      );

      return handleApi(
        request: () => _updateSettlementUseCase.execute(_settlementDetail!.settlementId, requestDto),
        onLoadingStart: () {
          _isUpdateSettlementLoading = true;
          _errorState = null;
          notifyListeners();
        },
        onLoadingEnd: () {
          _isUpdateSettlementLoading = false;
          notifyListeners();
        },
        onSuccess: (data) async {
          notifyListeners();
        },
        onError: (error) {
          _errorState = error;
          print(_errorState?.errorCode);
          print(_errorState?.message);
          print(_errorState?.title);
        }
      );
    } catch (e) {
      return false;
    }
  }


  /// 이미지가 추가될때마다 List<RecognizedText> 에 ocr결과를 하나씩 담음.
  Future<void> runOcrAll() async {
    final textRecognizer = TextRecognizer(
      script: TextRecognitionScript.korean,
    );

    _recognizedTexts = [];
    _isOcrLoading = true;
    notifyListeners();

    try {
      for (final imageFile in _images) {
        if (!await imageFile.exists()) continue;
        final bytes = await imageFile.readAsBytes();
        if (bytes.isEmpty) continue; // 빈 파일 스킵
        try {
          final inputImage = InputImage.fromFile(imageFile);
          final RecognizedText recognizedText = await textRecognizer.processImage(inputImage);
          _recognizedTexts.add(recognizedText);
        } catch (e) {
          appLog('개별 이미지 OCR 실패: $e');
          continue; // 하나 실패해도 나머지 계속 진행
        }
      }
    } catch (e) {
      appLog('OCR 실패: $e');
    } finally {
      textRecognizer.close();
      _isOcrLoading = false;
      notifyListeners();
    }
  }

  bool canSave({
    required String title,
    required String amount,
  }) {
    final hasImage = _images.isNotEmpty;
    final hasTitle = title.isNotEmpty;
    final hasAmount = (int.tryParse(amount) ?? 0) > 0;
    final hasCategory = _selectedCategory != AppCategory.unclassified;
    final hasFriend = _selectedFriendUuids.isNotEmpty;

    return hasImage && hasTitle && hasAmount && hasCategory && hasFriend;
  }

  /// Mapper를 사용해서 List<RecognizedText> 를 parseRequestDto로 만들기.
  Future<bool> parse() async {
    if (_recognizedTexts.isEmpty) return false;
    _parseExpenseRequestDto = ParseExpenseMapper.fromRecognizedTexts(_recognizedTexts);
    if (_parseExpenseRequestDto == null) return false;

    return handleApi(
      request: () => _parseExpenseUseCase.execute(_parseExpenseRequestDto!),
      onLoadingStart: () {
        _isParseExpenseLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isParseExpenseLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        _parseExpenseResponseDto = data;
        _parsedAmount = data.totalAmount?.toString() ?? '';
        _parsedStoreName = data.storeName ?? '';
        _parsedPaymentDate = data.paymentDate ?? '';
        _parsedBusinessNumber = data.businessNumber ?? '';
        _parsedAddress = data.address ?? '';
        _parsedItems = data.items?.map((e) => SettlementItemDto(  // 추가
          name: e.name,
          quantity: e.quantity,
          price: e.price,
        )).toList();
        if (data.category != null) {
          _selectedCategory = AppCategory.fromServerKey(data.category!);
        }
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

}