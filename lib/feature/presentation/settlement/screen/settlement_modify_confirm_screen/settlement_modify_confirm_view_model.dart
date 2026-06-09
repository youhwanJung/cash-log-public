import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/core/util/logger.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/create_settlement_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/participant_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/settlement_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/update_participants_request_dto.dart';
import 'package:cash_log_app/feature/domain/model/create_settlement.dart';
import 'package:cash_log_app/feature/domain/model/modify_settlement.dart';
import 'package:cash_log_app/feature/domain/model/settlement.dart';
import 'package:cash_log_app/feature/domain/use_case/create_settlement_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/update_settlement_participants_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/update_settlement_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:kakao_flutter_sdk_share/kakao_flutter_sdk_share.dart';
import 'package:url_launcher/url_launcher.dart';

@injectable
class SettlementModifyConfirmViewModel extends ChangeNotifier {
  final CreateSettlementUseCase _createSettlementUseCase;
  final UpdateSettlementParticipantsUseCase _updateSettlementParticipantsUseCase;
  final UpdateSettlementUseCase _updateSettlementUseCase;

  SettlementModifyConfirmViewModel(
      this._createSettlementUseCase,
      this._updateSettlementParticipantsUseCase,
      this._updateSettlementUseCase
  );

  bool _didLaunchExternal = false;

  // 전 화면에서 받아온 settlement 객체
  CreateSettlement? _initSettlement;
  CreateSettlement? get initSettlement => _initSettlement;

  ModifySettlement? _initModifySettlement;
  ModifySettlement? get initModifySettlement => _initModifySettlement;

  bool get isParticipantsOnly => _initModifySettlement?.modifyType == ModifySettlementType.participants;

  // 더보기 expanded 플래그
  bool _isExpanded = false;
  bool get isExpanded => _isExpanded;

  // 소비, 정산 생성 로딩
  bool _isUpdateSettlementLoading = false;
  bool get isUpdateSettlementLoading => _isUpdateSettlementLoading;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  Settlement? get settlement => _initSettlement?.settlement;

  String get totalAmountText =>
      '${formatNumber(settlement?.totalAmount ?? 0)}원';

  int get participantCount => settlement?.participants?.length ?? 0;

  String? get lastAutoUserId {
    final participants = _initSettlement?.settlement.participants;
    if (participants == null) return null;
    final autoList = participants.where((p) => !p.isManuallySet).toList();
    if (autoList.length == 1) return autoList.first.userId;
    return null;
  }

  bool get isTotalMismatch {
    final participants = _initSettlement?.settlement.participants;
    final total = _initSettlement?.settlement.totalAmount ?? 0;
    if (participants == null) return false;
    final sum = participants.fold(0, (sum, p) => sum + p.owedAmount);
    return sum != total;
  }

  bool get hasError {
    final participants = _initSettlement?.settlement.participants;
    final total = _initSettlement?.settlement.totalAmount ?? 0;
    if (participants == null) return false;
    return participants.any((p) => p.owedAmount < 0 || p.owedAmount > total);
  }

  String formatNumber(int number) =>
      number.toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (m) => '${m[1]},',
      );


  void init(ModifySettlement initModifySettlement) {
    _initModifySettlement = initModifySettlement;
    _initSettlement = _initModifySettlement?.createSettlement;
    notifyListeners();
  }

  /// 더보기 expanded 플래그 상태 변경.
  void toggleExpanded() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  String formatDate(DateTime? date) {
    if (date == null) return '-';
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  void updateParticipantAmount(String userId, int amount) {
    final participants = _initSettlement?.settlement.participants;
    final total = _initSettlement?.settlement.totalAmount ?? 0;
    if (participants == null) return;

    final index = participants.indexWhere((p) => p.userId == userId);
    if (index == -1) return;

    // 수동 설정된 애들 합계 (clamp 제거)
    final manualTotal = participants
        .where((p) => p.isManuallySet && p.userId != userId)
        .fold(0, (sum, p) => sum + p.owedAmount);

    // 자동 분배 대상
    final autoList = participants
        .where((p) => !p.isManuallySet && p.userId != userId)
        .toList();
    final autoCount = autoList.length;

    final remaining = total - amount - manualTotal;
    final autoOwed = autoCount > 0 ? (remaining / autoCount).round() : 0;

    final updated = participants.map((p) {
      if (p.userId == userId) {
        return p.copyWith(owedAmount: amount, isManuallySet: true);
      }
      if (p.isManuallySet) return p;
      return p.copyWith(owedAmount: autoOwed);
    }).toList();

    _initSettlement = CreateSettlement(
      settlement: _initSettlement!.settlement.copyWith(participants: updated),
      images: _initSettlement!.images,
    );

    notifyListeners();
  }

  /// 정산 내역 객체 생성학기.
  Future<bool> updateSettlement() async {
    try {
      if(_initModifySettlement?.settlementId == null) {
        return false;
      }

      final settlement = _initSettlement?.settlement;
      final images = _initSettlement?.images;

      if (settlement == null) return false;

      final participants = settlement.participants
          ?.map((p) => ParticipantRequestDto(
        userId: p.userId,
        owedAmount: p.owedAmount,
        paymentStatus: p.paymentStatus,
      ))
          .toList();

      final requestDto = CreateSettlementRequestDto(
        settlement: SettlementRequestDto(
          settlementName: settlement.settlementName,
          settlementCategory: settlement.settlementCategory,
          payerUserId: settlement.payerUserId,
          totalAmount: settlement.totalAmount,
          paymentDate: settlement.paymentDate,
          createdDate: settlement.createdDate,
          dueDate: settlement.dueDate,
          participants: participants,
          settlementOption: settlement.settlementOption,
        ),
        images: images,
      );

      print('=== participants (${participants?.length ?? 0}명) ===');
      participants?.forEach((p) {
        print('userId: ${p.userId}, owedAmount: ${p.owedAmount}, paymentStatus: ${p.paymentStatus}');
      });

      return handleApi(
        request: () => _updateSettlementUseCase.execute(_initModifySettlement!.settlementId, requestDto),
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
        onError: (error) => _errorState = error,
      );
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateSettlementParticipants() async {

    final participants = settlement?.participants?.map((p) => ParticipantRequestDto(
      userId: p.userId,
      owedAmount: p.owedAmount,
      paymentStatus: p.paymentStatus,
    )).toList() ?? [];

    UpdateParticipantsRequestDto requestDto = UpdateParticipantsRequestDto(modifyParticipants: participants);

    return handleApi(
      request: () => _updateSettlementParticipantsUseCase.execute(
        _initModifySettlement!.settlementId,
        requestDto
      ),
      onLoadingStart: () {
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        notifyListeners();
      },
      onSuccess: (data) async {
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<void> useKakaoSettlementService() async {
    final uri = Uri.parse('https://link.kakaopay.com/__/vBfAzxD');
    if (await canLaunchUrl(uri)) {
      _didLaunchExternal = true;
      await launchUrl(uri, mode: LaunchMode.externalApplication);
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

  Future<void> useLinkSettlementServcie() async {
    try {
      if (await ShareClient.instance.isKakaoTalkSharingAvailable()) {
        await ShareClient.instance.shareCustom(
          templateId: 131957,
          templateArgs: {
            'settlementName' : _initSettlement?.settlement.settlementName ?? '',
            'playerNickName': _initSettlement?.settlement?.participants?[0].nickname ?? '',
            'totalAmount': '${_initSettlement?.settlement?.totalAmount}',
            'participantCount': '${_initSettlement?.settlement.participants?.length}',
            'dueDate': formatDate(_initSettlement?.settlement?.dueDate),
          },
        );
      }
      _didLaunchExternal = true;
    } catch (e) {
      appLog('카카오 공유 실패: $e');
    }
  }

  bool consumeDidLaunchExternal() {
    final val = _didLaunchExternal;
    _didLaunchExternal = false;
    return val;
  }

  void clearErrorState() {
    _errorState = null;
  }
}