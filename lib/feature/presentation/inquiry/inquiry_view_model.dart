import 'dart:io';

import 'package:camera/camera.dart';
import 'package:cash_log_app/core/permission/permission_helper.dart';
import 'package:cash_log_app/core/util/api_handler.dart';
import 'package:cash_log_app/core/util/error_state.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/inquiry_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/request_dto/saved_inquiry_request_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/inquiry_item_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/notification_list_response_dto.dart';
import 'package:cash_log_app/feature/data/dto/response_dto/saved_inquiry_response_dto.dart';
import 'package:cash_log_app/feature/domain/use_case/delete_inquiry_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/edit_inquiry_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_inquiry_List_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_inquiry_detail_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/get_notification_list_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/read_alert_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/read_all_alert_use_case.dart';
import 'package:cash_log_app/feature/domain/use_case/saved_inquiry_use_case.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:http/http.dart' as http;

@injectable
class InquiryViewModel extends ChangeNotifier {
  SavedInquiryUseCase _savedInquiryUseCase;
  GetInquiryListUseCase _getInquiryListUseCase;
  GetInquiryDetailUseCase _getInquiryDetailUseCase;
  DeleteInquiryUseCase _deleteInquiryUseCase;
  EditInquiryUseCase _editInquiryUseCase;

  InquiryViewModel(
      this._savedInquiryUseCase,
      this._getInquiryListUseCase,
      this._getInquiryDetailUseCase,
      this._deleteInquiryUseCase,
      this._editInquiryUseCase,
  );

  String title = ''; // 제목
  String content = ''; // 내용

  bool _isSavedInquiry = false;
  bool get isSavedInquiry => _isSavedInquiry;

  bool _isGetInquiryListLoading = false;
  bool get isGetInquiryListLoading => _isGetInquiryListLoading;

  bool _isGetInquiryDetail = false;
  bool get isGetInquiryDetail => _isGetInquiryDetail;

  bool _isDeleteInquiryLoading = false;
  bool get isDeleteInquiryLoading => _isDeleteInquiryLoading;

  List<InquiryItemResponseDto>? _inquiryItemList;
  List<InquiryItemResponseDto>? get inquiryItemList => _inquiryItemList;

  SavedInquiryResponseDto? _inquiryDetail;
  SavedInquiryResponseDto? get inquiryDetail => _inquiryDetail;

  bool get isSubmitEnabled => title.trim().isNotEmpty && content.trim().isNotEmpty;

  // Images
  final List<File> _images = [];
  List<File> get images => List.unmodifiable(_images);

  ErrorState? _errorState;
  ErrorState? get errorState => _errorState;

  bool _isDisposed = false;

  // Image picker
  final ImagePicker _picker = ImagePicker();


  Future<bool> savedInquiry() async {
    InquiryRequestDto inquiryRequestDto = InquiryRequestDto(title: title, content: content);

    final multipartImages = await Future.wait(
      _images.map((file) async {
        final uniqueName = '${DateTime.now().millisecondsSinceEpoch}_${basename(file.path)}';
        return await MultipartFile.fromFile(
          file.path,
          filename: uniqueName,
        );
      }),
    );

    SavedInquiryRequestDto requestDto = SavedInquiryRequestDto(
      inquiryRequestDto: inquiryRequestDto,
      images: multipartImages
    );

    return handleApi(
      request: () => _savedInquiryUseCase.execute(requestDto),
      onLoadingStart: () {
        _isSavedInquiry = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isSavedInquiry = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<bool> editInquiry(int id) async {
    InquiryRequestDto inquiryRequestDto = InquiryRequestDto(title: title, content: content);

    final multipartImages = await Future.wait(
      _images.map((file) async {
        final uniqueName = '${DateTime.now().millisecondsSinceEpoch}_${basename(file.path)}';
        return await MultipartFile.fromFile(
          file.path,
          filename: uniqueName,
        );
      }),
    );

    SavedInquiryRequestDto requestDto = SavedInquiryRequestDto(
        inquiryRequestDto: inquiryRequestDto,
        images: multipartImages
    );

    return handleApi(
      request: () => _editInquiryUseCase.execute(requestDto, id),
      onLoadingStart: () {
        _isSavedInquiry = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isSavedInquiry = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<void> initInquiryEditScreen(SavedInquiryResponseDto inquiryDetail) async {
    title = inquiryDetail.title;
    content = inquiryDetail.content;
    _images.clear();

    if ((inquiryDetail.inquiryImages ?? []).isNotEmpty) {
      final imageFiles = await Future.wait(
        (inquiryDetail.inquiryImages ?? []).map((image) async {
          if (image.imageUrl == null) return null;
          final response = await http.get(Uri.parse(image.imageUrl!));
          if (response.bodyBytes.isEmpty) return null;
          final tempDir = await getTemporaryDirectory();
          final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
          final tempFile = File('${tempDir.path}/$fileName');
          await tempFile.writeAsBytes(response.bodyBytes);
          return tempFile;
        }),
      );
      _images.addAll(imageFiles.whereType<File>());
    }

    notifyListeners();
  }


  Future<bool> getInquiryList() async {
    return handleApi(
      request: () => _getInquiryListUseCase.execute(),
      onLoadingStart: () {
        _isGetInquiryListLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isGetInquiryListLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        _inquiryItemList = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  Future<SavedInquiryResponseDto?> getInquiryDetail(int id) async {
    await handleApi(
      request: () => _getInquiryDetailUseCase.execute(id),
      onLoadingStart: () {
        _isGetInquiryDetail = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isGetInquiryDetail = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        _inquiryDetail = data;
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
    return _inquiryDetail;
  }

  Future<bool> deleteInquiry(int id) async {
    return await handleApi(
      request: () => _deleteInquiryUseCase.execute(id),
      onLoadingStart: () {
        _isDeleteInquiryLoading = true;
        _errorState = null;
        notifyListeners();
      },
      onLoadingEnd: () {
        _isDeleteInquiryLoading = false;
        notifyListeners();
      },
      onSuccess: (data) async {
        notifyListeners();
      },
      onError: (error) => _errorState = error,
    );
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  @override
  void notifyListeners() {
    if (!_isDisposed) super.notifyListeners();
  }

  /// 제목 TextInput 값 변경.
  void onTitleChanged(String value) {
    title = value;
    notifyListeners();
  }

  /// 내용 TextInput 값 변경.
  void onContentChanged(String value) {
    content = value;
    notifyListeners();
  }

  /// 카메라로 촬영 하고 imageFile을 뱉음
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

  /// 갤러리에서 가져와서 imageFile을 뱉음
  Future<File?> pickImageFromGallery() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return null;
    return File(picked.path);
  }

  void addImage(File imageFile) {
    _images.add(imageFile);
    notifyListeners();
  }

  /// 이미지 삭제
  void removeImage(int index) {
    _images.removeAt(index);
    notifyListeners();
  }

  void clearErrorState() {
    _errorState = null;
  }
}