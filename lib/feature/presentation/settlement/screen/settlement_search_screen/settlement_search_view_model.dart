// settlement_search_view_model.dart
import 'dart:async';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/create_settlement_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/settlement_response_dto.dart';
import 'package:cash_log_app/feature/domain/model/recent_keyword.dart';
import 'package:cash_log_app/feature/domain/repository/recent_keyword_repository.dart';
import 'package:cash_log_app/feature/domain/use_case/get_settlement_detail_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/search_settlements_use_case.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

@injectable
class SettlementSearchViewModel extends ChangeNotifier {
  final SearchSettlementsUseCase _searchSettlementsUseCase;
  final RecentKeywordRepository _keywordRepository;
  final GetSettlementDetailUseCase _getSettlementDetailUseCase;

  SettlementSearchViewModel(
      this._searchSettlementsUseCase,
      this._keywordRepository,
      this._getSettlementDetailUseCase,
  );

  Timer? _debounceTimer;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  List<SettlementResponseDto> _allItems = [];
  List<SettlementResponseDto> get allItems => _allItems;

  final List<RecentKeyword> _recentKeywords = [];
  List<RecentKeyword> get recentKeywords => List.unmodifiable(_recentKeywords);

  CreateSettlementResponseDto? _settlementDetail;
  CreateSettlementResponseDto? get settlementDetail => _settlementDetail;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> roadSavedKeyword() async {
    final saved = await _keywordRepository.load();
    print(saved.length);
    _recentKeywords
      ..clear()
      ..addAll(saved);
    notifyListeners();
  }

  // 저장
  void addKeyword(String keyword) async {
    if (keyword.trim().isEmpty) return;
    _recentKeywords.removeWhere((k) => k.keyword == keyword);
    final newKeyword = RecentKeyword(keyword: keyword, createdAt: DateTime.now());
    _recentKeywords.insert(0, newKeyword);
    await _keywordRepository.save(_recentKeywords);
    notifyListeners();
  }

  void removeKeyword(int index) async {
    _recentKeywords.removeAt(index);
    await _keywordRepository.save(_recentKeywords);
    notifyListeners();
  }

  void clearAllKeywords() async {
    _recentKeywords.clear();
    await _keywordRepository.save(_recentKeywords);
    notifyListeners();
  }

  void onSearchChanged(String value) {
    _searchQuery = value;
    notifyListeners();

    _debounceTimer?.cancel();

    if (value.trim().isEmpty) {
      _allItems = [];
      _isLoading = false;
      notifyListeners();
      return;
    }

    _isLoading = true;  // 추가
    notifyListeners();

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      searchSettlements(value);
    });
  }

  void clearSearch() {
    _searchQuery = '';
    _allItems = [];
    notifyListeners();
  }

  Future<bool> searchSettlements(String keyword) async {
    return handleApi(
      request: () => _searchSettlementsUseCase.execute(keyword),
      onLoadingStart: () {
        _isLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        _allItems = data?.data ?? [];
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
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

  void clearErrorState() {
    _errorState = null;
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}