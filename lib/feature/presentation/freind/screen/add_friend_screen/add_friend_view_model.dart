import 'dart:async';

import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/core/util/logger.dart';
import 'package:cash_log_app/core/util/phone_utils.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/send_friend_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/user_response_dto.dart';
import 'package:cash_log_app/feature/domain/repository/cancel_friend_request_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_friend_candidate_list_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/reject_friend_request_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/send_friend_request_use_case.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddFriendViewModel extends ChangeNotifier {
  final GetFriendCandidateListUseCase _getFriendCandidateListUseCase;
  final SendFriendRequestUseCase _sendFriendRequestUseCase;
  final CancelFriendRequestUseCase _cancelFriendRequestUseCase;

  AddFriendViewModel(
      this._getFriendCandidateListUseCase,
      this._sendFriendRequestUseCase,
      this._cancelFriendRequestUseCase,
  );

  Timer? _debounceTimer;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  List<String> _phoneNumbers = [];  // 내 전화번호부에 있는 폰 번호를 다 담을 리스트.
  List<String> get phoneNumbers => _phoneNumbers;

  List<String>? _phoneLast4 = []; // 내 전화번호부에 있는 폰 번호 마지막 4자리 숫자만 담을 리스트.
  List<String>? get phoneLast4 => _phoneLast4;

  List<UserResponseDto> _friendCandidates = [];
  List<UserResponseDto> get friendCandidates => _friendCandidates;

  bool _isCandidatesLoading = true; // 친구 후보 리스트 로딩 상태
  bool get isCandidatesLoading => _isCandidatesLoading;

  bool _isSendFriendRequestLoading = false; // 친구 요청 전송 로딩 상태
  bool get isSendFriendRequestLoading => _isSendFriendRequestLoading;

  void onSearchChanged(String value) {
    _searchQuery = value;
    _friendCandidates = [];
    _isCandidatesLoading = true;
    notifyListeners();

    _debounceTimer?.cancel();

    if (value.trim().isEmpty) {
      _debounceTimer = Timer(const Duration(milliseconds: 100), () {
        getFriendCandidates();
      });
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      getFriendCandidates(value: value);
    });
  }

  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }

  void clearErrorState() {
    _errorState = null;
  }

  /// 친구 후보 리스트 가져오기
  Future<bool> getFriendCandidates({String? value}) async {
    print('getFriendCandidates 호출 - value: $value');
    if (value == null) {
      await fetchMyContactPhoneNumbers();
    }

    final bool isNumber = value != null && RegExp(r'^[0-9]+$').hasMatch(value);

    // 숫자면 마지막 4자리 추출
    final String? last4 = isNumber
        ? (value.length >= 4 ? value.substring(value.length - 4) : value)
        : null;

    return handleApi(
      request: () => _getFriendCandidateListUseCase.execute(
        phoneLast4: value == null
            ? _phoneLast4  // null이면 내 전화번호부 기반 검색
            : isNumber
            ? [last4!]  // 숫자면 마지막 4자리로 phoneLast4 검색
            : null,
        nickname: value == null
            ? null
            : isNumber
            ? null
            : value,  // 문자면 nickname으로
      ),
      onLoadingStart: () {
        _isCandidatesLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isCandidatesLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        _friendCandidates = data.data;
        for (final f in _friendCandidates) {
          appLog('uuid: ${f.uuid} | isRequested: ${f.isRequested}');
        }
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }


  /// 내 전화번호 부에서 모든 사용자의 전화번호 뒷자리 4개를 리스트에 담는 함수.
  Future<void> fetchMyContactPhoneNumbers() async {
    try {
      if (!await FlutterContacts.requestPermission()) return;

      final allContacts = await FlutterContacts.getContacts(
        withProperties: true,
        withPhoto: false,
      );

      final rawNumbers = await compute(_extractPhoneNumbers, allContacts);

      _phoneNumbers = PhoneUtils.normalizePhoneNumbers(rawNumbers);
      _phoneLast4 = _phoneNumbers.map((number) {
        return number.length >= 4 ? number.substring(number.length - 4) : number;
      }).toList();

    } catch (e) {
      print("전화번호 가져오기 실패: $e");
    }
    notifyListeners();
  }

// 톱레벨 함수 또는 static 함수로 선언 (compute 필수 조건)
  static List<String> _extractPhoneNumbers(List<Contact> contacts) {
    return contacts
        .expand((contact) => contact.phones.map((p) => p.number))
        .toList();
  }

  Future<bool> sendFriendRequest(String toUserId) async {
    return handleApi(
      request: () => _sendFriendRequestUseCase.execute(SendFriendRequestDto(
        toUserId: toUserId
      )),
      onLoadingStart: () {
        _isSendFriendRequestLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isSendFriendRequestLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        await getFriendCandidates(value: _searchQuery.isEmpty ? null : _searchQuery);
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<bool> cancelFriendRequest(int? requestId) async {
    if(requestId == null) {
      return false;
    }
    return handleApi(
      request: () => _cancelFriendRequestUseCase.execute(requestId),
      onLoadingStart: () {
        _isSendFriendRequestLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isSendFriendRequestLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        await getFriendCandidates(value: _searchQuery.isEmpty ? null : _searchQuery);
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