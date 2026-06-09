

import 'dart:io';
import 'package:cash_log_app/core/util/logger.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

@injectable
class ImageCropViewModel extends ChangeNotifier {

  ImageCropViewModel();

  bool _isInitialized = false;

  File? _imageFile;
  File? get imageFile => _imageFile;

  double? _imageWidth;
  double? get imageWidth => _imageWidth;

  double? _imageHeight;
  double? get imageHeight => _imageHeight;

  Offset _boxOffset = Offset.zero;
  Offset get boxOffset => _boxOffset;

  double _boxWidth = 100.0;
  double get boxWidth => _boxWidth;

  double _boxHeight = 100.0;
  double get boxHeight => _boxHeight;

  File? _croppedFile;
  File? get croppedFile => _croppedFile;

  bool _isProcessing = false;
  bool get isProcessing => _isProcessing;

  double? _renderedWidth;
  double? _renderedHeight;

  void init(File imageFile) async {
    _imageFile = imageFile;
    notifyListeners();
  }

  void setRenderedSize(double width, double height) {
    _renderedWidth = width;
    _renderedHeight = height;
  }

  void updateBoxOffsetWithLimit(Offset delta, double imageWidth, double imageHeight) {
    // 새로운 오프셋 계산
    final newDx = _boxOffset.dx + delta.dx;
    final newDy = _boxOffset.dy + delta.dy;

    // 이미지 영역 내로 제한
    final maxDx = imageWidth / 2 - _boxWidth / 2;
    final minDx = -imageWidth / 2 + _boxWidth / 2;
    final maxDy = imageHeight / 2 - _boxHeight / 2;
    final minDy = -imageHeight / 2 + _boxHeight / 2;

    _boxOffset = Offset(
      newDx.clamp(minDx, maxDx),
      newDy.clamp(minDy, maxDy),
    );

    notifyListeners();
  }

  void initBoxSize(double renderedWidth, double renderedHeight) {
    if (_isInitialized) return;
    _boxWidth = renderedWidth;
    _boxHeight = renderedHeight;
    _boxOffset = Offset.zero;
    _isInitialized = true;
    notifyListeners();
  }

  void updateBoxSize(Offset delta, String corner, double imageWidth, double imageHeight) {
    double newWidth = _boxWidth;
    double newHeight = _boxHeight;
    double newDx = _boxOffset.dx;
    double newDy = _boxOffset.dy;

    switch (corner) {
      case 'topLeft':
        newWidth = _boxWidth - delta.dx;
        newHeight = _boxHeight - delta.dy;
        newDx = _boxOffset.dx + delta.dx / 2;
        newDy = _boxOffset.dy + delta.dy / 2;
        break;
      case 'topRight':
        newWidth = _boxWidth + delta.dx;
        newHeight = _boxHeight - delta.dy;
        newDx = _boxOffset.dx + delta.dx / 2;
        newDy = _boxOffset.dy + delta.dy / 2;
        break;
      case 'bottomLeft':
        newWidth = _boxWidth - delta.dx;
        newHeight = _boxHeight + delta.dy;
        newDx = _boxOffset.dx + delta.dx / 2;
        newDy = _boxOffset.dy + delta.dy / 2;
        break;
      case 'bottomRight':
        newWidth = _boxWidth + delta.dx;
        newHeight = _boxHeight + delta.dy;
        newDx = _boxOffset.dx + delta.dx / 2;
        newDy = _boxOffset.dy + delta.dy / 2;
        break;
    }

    // 최소/최대 크기 제한
    newWidth = newWidth.clamp(50.0, imageWidth);
    newHeight = newHeight.clamp(50.0, imageHeight);

    // 이미지 영역 내로 제한
    final maxDx = imageWidth / 2 - newWidth / 2;
    final minDx = -imageWidth / 2 + newWidth / 2;
    final maxDy = imageHeight / 2 - newHeight / 2;
    final minDy = -imageHeight / 2 + newHeight / 2;

    _boxWidth = newWidth;
    _boxHeight = newHeight;
    _boxOffset = Offset(
      newDx.clamp(minDx, maxDx),
      newDy.clamp(minDy, maxDy),
    );

    notifyListeners();
  }

  void updateBoxSizeFromEdge(Offset delta, String edge, double imageWidth, double imageHeight) {
    double newWidth = _boxWidth;
    double newHeight = _boxHeight;
    double newDx = _boxOffset.dx;
    double newDy = _boxOffset.dy;

    switch (edge) {
      case 'top':
        newHeight = _boxHeight - delta.dy;
        newDy = _boxOffset.dy + delta.dy / 2;
        break;
      case 'right':
        newWidth = _boxWidth + delta.dx;
        newDx = _boxOffset.dx + delta.dx / 2;
        break;
      case 'bottom':
        newHeight = _boxHeight + delta.dy;
        newDy = _boxOffset.dy + delta.dy / 2;
        break;
      case 'left':
        newWidth = _boxWidth - delta.dx;
        newDx = _boxOffset.dx + delta.dx / 2;
        break;
    }

    // 최소/최대 크기 제한
    newWidth = newWidth.clamp(50.0, imageWidth);
    newHeight = newHeight.clamp(50.0, imageHeight);

    // 이미지 영역 내로 제한
    final maxDx = imageWidth / 2 - newWidth / 2;
    final minDx = -imageWidth / 2 + newWidth / 2;
    final maxDy = imageHeight / 2 - newHeight / 2;
    final minDy = -imageHeight / 2 + newHeight / 2;

    _boxWidth = newWidth;
    _boxHeight = newHeight;
    _boxOffset = Offset(
      newDx.clamp(minDx, maxDx),
      newDy.clamp(minDy, maxDy),
    );

    notifyListeners();
  }

  Future<File?> cropImage() async {
    if (_imageFile == null) return null;
    if (_renderedWidth == null || _renderedHeight == null) return null;

    _isProcessing = true;
    notifyListeners();

    try {
      final tempDir = await getTemporaryDirectory();

      final croppedFile = await compute(_cropImageIsolate, {
        'imagePath': _imageFile!.path,
        'tempDirPath': tempDir.path,
        'renderedWidth': _renderedWidth!,
        'renderedHeight': _renderedHeight!,
        'boxWidth': _boxWidth,
        'boxHeight': _boxHeight,
        'boxOffsetDx': _boxOffset.dx,
        'boxOffsetDy': _boxOffset.dy,
      });

      if (croppedFile == null) return null;
      _croppedFile = croppedFile;
      return croppedFile;

    } catch (e) {
      appLog('크롭 에러: $e');
      return null;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  static Future<File?> _cropImageIsolate(Map<String, dynamic> params) async {
    final imagePath = params['imagePath'] as String;
    final tempDirPath = params['tempDirPath'] as String; // 👈
    final renderedWidth = params['renderedWidth'] as double;
    final renderedHeight = params['renderedHeight'] as double;
    final boxWidth = params['boxWidth'] as double;
    final boxHeight = params['boxHeight'] as double;
    final boxOffsetDx = params['boxOffsetDx'] as double;
    final boxOffsetDy = params['boxOffsetDy'] as double;

    final bytes = await File(imagePath).readAsBytes();
    var originalImage = img.decodeImage(bytes);
    if (originalImage == null) return null;

    originalImage = img.bakeOrientation(originalImage);

    final scaleX = originalImage.width / renderedWidth;
    final scaleY = originalImage.height / renderedHeight;

    final cropX = ((renderedWidth / 2 - boxWidth / 2 + boxOffsetDx) * scaleX).toInt();
    final cropY = ((renderedHeight / 2 - boxHeight / 2 + boxOffsetDy) * scaleY).toInt();
    final cropWidth = (boxWidth * scaleX).toInt();
    final cropHeight = (boxHeight * scaleY).toInt();

    final croppedImage = img.copyCrop(
      originalImage,
      x: cropX,
      y: cropY,
      width: cropWidth,
      height: cropHeight,
    );

    final croppedPath = '$tempDirPath/cropped_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final croppedFile = File(croppedPath);
    await croppedFile.writeAsBytes(img.encodeJpg(croppedImage, quality: 95));

    return croppedFile;
  }
}