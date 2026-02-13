import 'dart:io';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  /// Requests all permissions needed for screen recording with camera PiP.
  /// Returns `true` if ALL critical permissions are granted.
  static Future<bool> requestAllPermissions() async {
    final permissions = <Permission>[
      Permission.camera,
      Permission.microphone,
    ];

    // On Android 13+ use Permission.videos; older uses storage
    if (Platform.isAndroid) {
      permissions.add(Permission.videos);
      permissions.add(Permission.storage);
    } else if (Platform.isIOS) {
      permissions.add(Permission.photos);
    }

    final statuses = await permissions.request();

    final cameraGranted = statuses[Permission.camera]?.isGranted ?? false;
    final micGranted = statuses[Permission.microphone]?.isGranted ?? false;

    bool storageGranted = true;
    if (Platform.isAndroid) {
      storageGranted = (statuses[Permission.videos]?.isGranted ?? false) ||
          (statuses[Permission.storage]?.isGranted ?? false);
    } else if (Platform.isIOS) {
      storageGranted = statuses[Permission.photos]?.isGranted ?? false;
    }

    return cameraGranted && micGranted && storageGranted;
  }

  /// Check if a specific permission is permanently denied so we can
  /// direct the user to app settings.
  static Future<bool> isPermanentlyDenied(Permission permission) async {
    return await permission.isPermanentlyDenied;
  }

  /// Opens the app settings page so the user can manually grant permissions.
  static Future<void> openSettings() async {
    await openAppSettings();
  }
}
