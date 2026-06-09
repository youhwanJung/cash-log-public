import 'package:permission_handler/permission_handler.dart';

class PermissionHelper {
  PermissionHelper._();

  ///카메라 권한 체크
  static Future<bool> checkCameraPermission({
    Future<void> Function()? onPermanetlyDenied,
  }) async {
    final status = await Permission.camera.status;

    if (status.isGranted) {
      return true;
    }

    if (status.isDenied) {
      final result = await Permission.camera.request();
      return result.isGranted;
    }

    if (status.isPermanentlyDenied) {
      if (onPermanetlyDenied != null) {
        await onPermanetlyDenied();
      } else {
        await openAppSettings();
      }
      return false;
    }
    return false;
  }

  /// 연락처 권한 체크
  static Future<bool> checkContactsPermission({
    Future<void> Function()? onPermanetlyDenied,
  }) async {
    final status = await Permission.contacts.status;

    if (status.isGranted) {
      return true;
    }

    if (status.isDenied) {
      final result = await Permission.contacts.request();
      return result.isGranted;
    }

    if (status.isPermanentlyDenied) {
      if (onPermanetlyDenied != null) {
        await onPermanetlyDenied();
      } else {
        await openAppSettings();
      }
      return false;
    }
    return false;
  }
}