import 'dart:async';
import 'dart:io';
import 'package:cash_log_app/core/stroage/secure_stroage.dart';
import 'package:cash_log_app/core/util/logger.dart';
import 'package:cash_log_app/enum/payment_status_enum.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/expense_item_request_dto.dart';
import 'package:collection/collection.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/settlement_item_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/settlement_option_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/friend_response_dto.dart';
import 'package:cash_log_app/feature/domain/model/create_settlement.dart';
import 'package:cash_log_app/feature/domain/model/participants.dart';
import 'package:cash_log_app/feature/domain/model/settlement.dart';
import 'package:cash_log_app/feature/domain/use_case/create_settlement_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_friend_list_use_case.dart';
import 'package:path/path.dart';
import 'package:cash_log_app/core/permission/permission_helper.dart';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/app_category.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/parse_expense_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/parse_expense_response_dto.dart';
import 'package:cash_log_app/feature/data/mapper/parse_expense_mapper.dart';
import 'package:cash_log_app/feature/domain/use_case/create_expense_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/parse_expense_use_case.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/expense_from_screen/expense_from_view_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';

@injectable
class ExpenseInputViewModel extends ChangeNotifier {
  final ParseExpenseUseCase _parseExpenseUseCase;
  final CreateExpenseUseCase _createExpenseUseCase;
  final GetFriendListUseCase _getFriendListUseCase;
  final CreateSettlementUseCase _createSettlementUseCase;

  ExpenseInputViewModel(
      this._parseExpenseUseCase,
      this._createExpenseUseCase,
      this._getFriendListUseCase,
      this._createSettlementUseCase,
  );

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  // Image picker
  final ImagePicker _picker = ImagePicker();

  // Images
  final List<File> _images = [];
  List<File> get images => List.unmodifiable(_images);

  // 소비 타입 저장
  ExpenseType? _expenseType;
  ExpenseType? get expenseType => _expenseType;

  bool _isSearchLoading = false;
  bool get isSearchLoading => _isSearchLoading;

  // 기본정보 expense 활성화 여부 상태
  bool _isBasicInfoExpanded = true;
  bool get isBasicInfoExpanded => _isBasicInfoExpanded;

  // 기본정보 (선택) expense 활성화 여부 상태
  bool _isOptionalInfoExpanded = false;
  bool get isOptionalInfoExpanded => _isOptionalInfoExpanded;

  // 카테고리 선택 인덱스값
  AppCategory _selectedCategory = AppCategory.unclassified;
  AppCategory get selectedCategory => _selectedCategory;

  //정산 마감 날짜 저장
  DateTime? _settlementDueDate;
  DateTime? get settlementDueDate => _settlementDueDate;

  // 임시 선택 (바텀시트 내부용) - uuid 기반으로 변경
  final Set<String> _tempSelectedFriendUuids = {};
  Set<String> get tempSelectedFriendUuids => Set.unmodifiable(_tempSelectedFriendUuids);

  // 확정된 선택 - uuid 기반으로 변경
  final Set<String> _selectedFriendUuids = {};
  Set<String> get selectedFriendUuids => Set.unmodifiable(_selectedFriendUuids);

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

  // OCR 로딩.
  bool _isOcrLoading = false;
  bool get isOcrLoading => _isOcrLoading;

  // OCR 전처리 로딩
  bool _isParseExpenseLoading = false;
  bool get isParseExpenseLoading => _isParseExpenseLoading;

  // 소비, 정산 생성 로딩
  bool _isCreateExpenseLoading = false;
  bool get isCreateExpenseLoading => _isCreateExpenseLoading;

  // OCR 원천 텍스트 블럭을 담고있음.
  List<RecognizedText> _recognizedTexts = [];
  List<RecognizedText> get recognizedTexts => _recognizedTexts;

  // parse api 호출을 위해, RequestDto 생성.
  ParseExpenseRequestDto? _parseExpenseRequestDto;
  ParseExpenseRequestDto? get parseExpenseRequestDto => _parseExpenseRequestDto;

  // parse api 호출 후, 화면에 ocr 정제된 데이터를 보여주기 위해 객체에 담아둠.
  ParseExpenseResponseDto? _parseExpenseResponseDto;
  ParseExpenseResponseDto? get parseExpenseResponseDto => _parseExpenseResponseDto;

  // 정산 이름
  String _parsedTitle = '';
  String get parsedTitle => _parsedTitle;

  // 정산 금액
  String _parsedAmount = '';
  String get parsedAmount => _parsedAmount;

  // 가맹점명
  String _parsedStoreName = '';
  String get parsedStoreName => _parsedStoreName;

  // 결제일자
  String _parsedPaymentDate = '';
  String get parsedPaymentDate => _parsedPaymentDate;

  // 사업자 번호
  String _parsedBusinessNumber = '';
  String get parsedBusinessNumber => _parsedBusinessNumber;

  // 주소
  String _parsedAddress = '';
  String get parsedAddress => _parsedAddress;

  // 페이징 상태 추가
  int _friendCurrentPage = 0;
  bool _friendHasMore = true;
  bool _isFriendPagingLoading = false;
  bool get isFriendPagingLoading => _isFriendPagingLoading;

  Timer? _debounceTimer;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  final Map<String, FriendResponseDto> _friendCache = {};

  String get titleLabel => _expenseType == ExpenseType.settlement ? '정산명' : '지출명';
  String get titleHint => _expenseType == ExpenseType.settlement ? '정산명 입력' : '지출명 입력';
  String get appPageSubTitle => _expenseType == ExpenseType.settlement
      ? '지출 정보를 입력한 후 정산할 친구를 선택해 주세요.'
      : '지출 정보를 입력해 주세요.';

  DateTime? get parsedPaymentDateTime {
    if (_parsedPaymentDate.isEmpty) return null;
    try {
      return DateTime.parse(_parsedPaymentDate);
    } catch (_) {
      return null;
    }
  }
  // 내친구 목록 담기
  FriendListResponseDto? _friendList;
  FriendListResponseDto? get friendList => _friendList;

  // 정산 객체를 담기
  CreateSettlement? _initSettlement;
  CreateSettlement? get initSettlement => _initSettlement;

  // 버튼 비활성화 플래그.
  bool get isSubmitEnabled {
    if (_expenseType == ExpenseType.settlement) {
      return _images.isNotEmpty &&
          _parsedTitle.trim().isNotEmpty &&
          _parsedAmount.trim().isNotEmpty &&
          _selectedFriendUuids.isNotEmpty &&
          _selectedCategory != AppCategory.unclassified &&
          _settlementDueDate != null;
    }
    return _images.isNotEmpty &&
        _parsedTitle.trim().isNotEmpty &&
        _parsedAmount.trim().isNotEmpty;
  }

  /// Init
  void init(ExpenseType expenseType) {
    _expenseType = expenseType;
    if(_expenseType == ExpenseType.settlement) {
      getFriendList();
    }
    notifyListeners();
  }

  /// 지출명, 정산명 텍스트 필드 값 vm 동기화.
  void onTitleChanged(String value) {
    _parsedTitle = value;
    notifyListeners();
  }

  /// 결재금액 텍스트 필드 값 vm 동기화
  void onAmountChanged(String value) {
    _parsedAmount = value;
    notifyListeners();
  }

  /// 가맹점명 텍스트 필드 값 vm 동기화
  void onStoreNameChanged(String value) {
    _parsedStoreName = value;
    notifyListeners();
  }

  /// 결재 일자 텍스트 필드 값 vm 동기화
  void onPaymentDateChanged(String value) {
    _parsedPaymentDate = value;
    notifyListeners();
  }

  /// 사업자 번호 텍스트 필드 값 vm e동기화.
  void onBusinessNumberChanged(String value) {
    _parsedBusinessNumber = value;
    notifyListeners();
  }

  /// 결재 일자 텍스트 필드 값 vm e동기화.
  void onAddressChanged(String value) {
    _parsedAddress = value;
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

  /// 카테고리 인덱스 설정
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
    _tempSelectedFriendUuids.addAll(_selectedFriendUuids);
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

  /// 친구 리스트에서 확정된애들을 삭제.
  void removeSelectedFriend(String uuid) {
    _selectedFriendUuids.remove(uuid);
    notifyListeners();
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
        final inputImage = InputImage.fromFile(imageFile);
        final RecognizedText recognizedText = await textRecognizer.processImage(inputImage);
        _recognizedTexts.add(recognizedText);
      }
    } catch (e) {
      appLog('OCR 실패: $e');
    } finally {
      textRecognizer.close();
      _isOcrLoading = false;
      notifyListeners();
    }
  }

  /// Mapper를 사용해서 List<RecognizedText> 를 parseRequestDto로 만들기.
  Future<bool> parse() async {
    if (_recognizedTexts.isEmpty) return false;
    _parseExpenseRequestDto = ParseExpenseMapper.fromRecognizedTexts(_recognizedTexts);

    if(_parseExpenseRequestDto == null) return false;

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
        _parsedTitle = '';
        _parsedAmount = data.totalAmount?.toString() ?? '';
        _parsedStoreName = data.storeName ?? '';
        _parsedPaymentDate = data.paymentDate ?? '';
        _parsedBusinessNumber = data.businessNumber ?? '';
        _parsedAddress = data.address ?? '';
        if (data.category != null) {
          _selectedCategory = AppCategory.fromServerKey(data.category!);
        }
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 소비 내역 생성하기
  Future<bool> createExpense() async {

    final multipartImages = await Future.wait(
      _images.map((file) async {
        final uniqueName = '${DateTime.now().millisecondsSinceEpoch}_${basename(file.path)}';
        return await MultipartFile.fromFile(
          file.path,
          filename: uniqueName,
        );
      }),
    );

    return handleApi(
      request: () => _createExpenseUseCase.execute(CreateExpenseRequestDto(
          expense: ExpenseRequestDto(
            storeName: _parsedStoreName,
            businessNumber: _parsedBusinessNumber,
            address: _parsedAddress,
            totalAmount: int.tryParse(_parsedAmount),
            paymentDate: _parsedPaymentDate,
            category: _selectedCategory.serverKey,
            description: _parseExpenseResponseDto?.description,
            items: _parseExpenseResponseDto?.items.map((e) {
              return ExpenseItemRequestDto(
                name: e.name,
                price: e.price,
                quantity: e.quantity,
                itemTotal: e.totalPrice,
              );
            }).toList() ?? [],
          ),
          images: multipartImages
      )),
      onLoadingStart: () {
        _isCreateExpenseLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isCreateExpenseLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  /// 정산 내역 객체 생성학기.
  Future<bool> createSettlement() async {
    try {
      /// 1. 내 정보 가져오기
      final userInfo = await SecureStorage.getUserInfo();
      if(userInfo?.uuid == null) {
        return false;
      }

      /// 2. image MultiPart file List 생성.
      final multipartImages = await Future.wait(
        _images.map((file) async {
          final uniqueName = '${DateTime.now().millisecondsSinceEpoch}_${basename(file.path)}';
          return await MultipartFile.fromFile(file.path, filename: uniqueName);
        }),
      );

      final friends = selectedFriends;
      final total = _parseExpenseResponseDto?.totalAmount ?? 0;
      final count = friends.length + 1;
      final owedAmount = (total / count).round();

      /// 3. 정산 참여 리스트 생성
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

      /// 4. Menu Item 객체 생성.
      final items = _parseExpenseResponseDto?.items.map((e) => SettlementItemDto(
        name: e.name,
        price: e.price,
        quantity: e.quantity,
      )).toList() ?? [];

      _initSettlement = CreateSettlement(
        settlement: Settlement(
          settlementName: _parsedTitle,
          settlementCategory: _selectedCategory.serverKey,
          payerUserId: userInfo.uuid,
          totalAmount: _parseExpenseResponseDto?.totalAmount,
          createdDate: DateTime.now(),
          paymentDate: DateTime.tryParse(_parsedPaymentDate),
          dueDate: _settlementDueDate,
          participants: participants,
          settlementOption: SettlementOptionDto(
            storeName: _parsedStoreName,
            address: _parsedAddress,
            description: _parseExpenseResponseDto?.description,
            businessNumber: _parsedBusinessNumber,
            items: items,
          ),
        ),
        images: multipartImages,
      );
      return true;
    }catch (e) {
      return false;
    }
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

  void resetFriendList() {
    _searchQuery = '';
    _friendCurrentPage = 0;
    _friendHasMore = true;
    _friendList = null;
    _debounceTimer?.cancel();
    getFriendList();
  }

  void clearErrorState() {
    _errorState = null;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}