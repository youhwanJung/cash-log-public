import 'dart:async';
import 'dart:io';
import 'package:cash_log_app/core/theme/colors/app_colors.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/image_crop_screen/image_crop_view_model.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/image_crop_screen/painter/coner_painter.dart';
import 'package:cash_log_app/feature/presentation/expense_from/screen/image_crop_screen/painter/overlay_painer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ImageCropBox extends StatelessWidget {
  final File? imageFile;
  final double paddingValue;

  const ImageCropBox({
    super.key,
    required this.imageFile,
    this.paddingValue = 10.0,
  });

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ImageCropViewModel>();

    return LayoutBuilder(
      builder: (context, constraints) {
        return FutureBuilder<Size>(
          future: _getImageSize(imageFile!),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final imageSize = snapshot.data!;
            final containerWidth = constraints.maxWidth;
            final containerHeight = constraints.maxHeight;

            final imageAspectRatio = imageSize.width / imageSize.height;
            final availableWidth = containerWidth - (paddingValue * 2);
            final availableHeight = containerHeight - (paddingValue * 2);
            final containerAspectRatio = availableWidth / availableHeight;

            double renderedWidth;
            double renderedHeight;

            if (imageAspectRatio > containerAspectRatio) {
              renderedWidth = availableWidth;
              renderedHeight = availableWidth / imageAspectRatio;
            } else {
              renderedHeight = availableHeight;
              renderedWidth = availableHeight * imageAspectRatio;
            }

            // 박스 초기화
            WidgetsBinding.instance.addPostFrameCallback((_) {
              vm.initBoxSize(renderedWidth, renderedHeight);
              vm.setRenderedSize(renderedWidth, renderedHeight);
            });

            final imageLeft = (containerWidth - renderedWidth) / 2;
            final imageTop = (containerHeight - renderedHeight) / 2;

            return Stack(
              children: [
                Center(
                  child: Padding(
                    padding: EdgeInsets.all(paddingValue),
                    child: Image.file(imageFile!, fit: BoxFit.contain),
                  ),
                ),
                // 오버레이
                Positioned(
                  left: imageLeft,
                  top: imageTop,
                  child: CustomPaint(
                    size: Size(renderedWidth, renderedHeight),
                    painter: OverlayPainter(
                      boxRect: Rect.fromLTWH(
                        renderedWidth / 2 - vm.boxWidth / 2 + vm.boxOffset.dx,
                        renderedHeight / 2 - vm.boxHeight / 2 + vm.boxOffset.dy,
                        vm.boxWidth,
                        vm.boxHeight,
                      ),
                    ),
                  ),
                ),
                // 박스 이동용 Gesture
                Positioned(
                  left: imageLeft + renderedWidth / 2 - vm.boxWidth / 2 + vm.boxOffset.dx,
                  top: imageTop + renderedHeight / 2 - vm.boxHeight / 2 + vm.boxOffset.dy,
                  child: GestureDetector(
                    onPanUpdate: (details) {
                      vm.updateBoxOffsetWithLimit(details.delta, renderedWidth, renderedHeight);
                    },
                    child: Container(
                      height: vm.boxHeight,
                      width: vm.boxWidth,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.common100, width: 2),
                      ),
                    ),
                  ),
                ),
                // 코너 핸들
                _buildCornerHandle('topLeft', imageLeft, imageTop, vm, renderedWidth, renderedHeight),
                _buildCornerHandle('topRight', imageLeft, imageTop, vm, renderedWidth, renderedHeight),
                _buildCornerHandle('bottomLeft', imageLeft, imageTop, vm, renderedWidth, renderedHeight),
                _buildCornerHandle('bottomRight', imageLeft, imageTop, vm, renderedWidth, renderedHeight),
                // 엣지 핸들
                _buildEdgeHandle('top', imageLeft, imageTop, vm, renderedWidth, renderedHeight),
                _buildEdgeHandle('right', imageLeft, imageTop, vm, renderedWidth, renderedHeight),
                _buildEdgeHandle('bottom', imageLeft, imageTop, vm, renderedWidth, renderedHeight),
                _buildEdgeHandle('left', imageLeft, imageTop, vm, renderedWidth, renderedHeight),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildCornerHandle(String corner, double imageLeft, double imageTop, ImageCropViewModel vm, double renderedWidth, double renderedHeight) {
    late double left, top;

    switch (corner) {
      case 'topLeft':
        left = imageLeft + renderedWidth / 2 - vm.boxWidth / 2 + vm.boxOffset.dx - 50;
        top = imageTop + renderedHeight / 2 - vm.boxHeight / 2 + vm.boxOffset.dy - 50;
        break;
      case 'topRight':
        left = imageLeft + renderedWidth / 2 - vm.boxWidth / 2 + vm.boxOffset.dx + vm.boxWidth - 50;
        top = imageTop + renderedHeight / 2 - vm.boxHeight / 2 + vm.boxOffset.dy - 50;
        break;
      case 'bottomLeft':
        left = imageLeft + renderedWidth / 2 - vm.boxWidth / 2 + vm.boxOffset.dx - 50;
        top = imageTop + renderedHeight / 2 - vm.boxHeight / 2 + vm.boxOffset.dy + vm.boxHeight - 50;
        break;
      case 'bottomRight':
        left = imageLeft + renderedWidth / 2 - vm.boxWidth / 2 + vm.boxOffset.dx + vm.boxWidth - 50;
        top = imageTop + renderedHeight / 2 - vm.boxHeight / 2 + vm.boxOffset.dy + vm.boxHeight - 50;
        break;
    }

    return Positioned(
      left: left,
      top: top,
      child: GestureDetector(
        onPanUpdate: (details) {
          vm.updateBoxSize(details.delta, corner, renderedWidth, renderedHeight);
        },
        child: Container(
          width: 100,
          height: 100,
          color: Colors.transparent,
          child: CustomPaint(
            painter: CornerPainter(corner: corner),
          ),
        ),
      ),
    );
  }

  Widget _buildEdgeHandle(String edge, double imageLeft, double imageTop, ImageCropViewModel vm, double renderedWidth, double renderedHeight) {
    bool isHorizontal = edge == 'top' || edge == 'bottom';
    double left = 0, top = 0;

    switch (edge) {
      case 'top':
        left = imageLeft + renderedWidth / 2 - vm.boxWidth / 2 + vm.boxOffset.dx + vm.boxWidth / 2 - 50;
        top = imageTop + renderedHeight / 2 - vm.boxHeight / 2 + vm.boxOffset.dy - 50;
        break;
      case 'right':
        left = imageLeft + renderedWidth / 2 - vm.boxWidth / 2 + vm.boxOffset.dx + vm.boxWidth - 50;
        top = imageTop + renderedHeight / 2 - vm.boxHeight / 2 + vm.boxOffset.dy + vm.boxHeight / 2 - 50;
        break;
      case 'bottom':
        left = imageLeft + renderedWidth / 2 - vm.boxWidth / 2 + vm.boxOffset.dx + vm.boxWidth / 2 - 50;
        top = imageTop + renderedHeight / 2 - vm.boxHeight / 2 + vm.boxOffset.dy + vm.boxHeight - 50;
        break;
      case 'left':
        left = imageLeft + renderedWidth / 2 - vm.boxWidth / 2 + vm.boxOffset.dx - 50;
        top = imageTop + renderedHeight / 2 - vm.boxHeight / 2 + vm.boxOffset.dy + vm.boxHeight / 2 - 50;
        break;
    }

    return Positioned(
      left: left,
      top: top,
      child: GestureDetector(
        onPanUpdate: (details) {
          vm.updateBoxSizeFromEdge(details.delta, edge, renderedWidth, renderedHeight);
        },
        child: Container(
          width: 100,
          height: 100,
          color: Colors.transparent,
          child: Center(
            child: Container(
              width: isHorizontal ? 30 : 8,
              height: isHorizontal ? 8 : 30,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.common100, width: 2),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<Size> _getImageSize(File imageFile) async {
    final completer = Completer<Size>();
    final image = Image.file(imageFile).image;

    image.resolve(const ImageConfiguration()).addListener(
      ImageStreamListener((info, _) {
        completer.complete(Size(info.image.width.toDouble(), info.image.height.toDouble()));
      }),
    );

    return completer.future;
  }
}
