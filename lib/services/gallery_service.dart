import 'dart:io';
import 'package:gal/gal.dart';

class GalleryService {
  /// Saves the video at [filePath] to the system gallery.
  /// Returns `true` on success.
  /// After a successful save the temporary file is deleted to free space.
  static Future<bool> saveToGallery(String filePath) async {
    try {
      await Gal.putVideo(filePath, album: 'Screen Recordings');

      // Clean up temp file
      final tempFile = File(filePath);
      if (await tempFile.exists()) {
        await tempFile.delete();
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  /// Opens the default system gallery / Photos app.
  static Future<void> openGallery() async {
    try {
      await Gal.open();
    } catch (_) {
      // Silently fail — user can open gallery manually
    }
  }

  /// Checks whether saving to gallery is supported & permitted.
  static Future<bool> hasAccess() async {
    return await Gal.hasAccess(toAlbum: true);
  }

  /// Requests gallery access permission.
  static Future<bool> requestAccess() async {
    return await Gal.requestAccess(toAlbum: true);
  }
}
