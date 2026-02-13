import 'package:flutter_screen_recording/flutter_screen_recording.dart';

class RecordingService {
  bool _isRecording = false;

  bool get isRecording => _isRecording;

  /// Starts screen recording with audio.
  /// [title] is used as the recording filename prefix.
  Future<bool> startRecording(String title) async {
    try {
      final started =
          await FlutterScreenRecording.startRecordScreenAndAudio(title);
      _isRecording = started;
      return started;
    } catch (e) {
      _isRecording = false;
      return false;
    }
  }

  /// Stops the current recording and returns the file path.
  /// Returns `null` if no recording was in progress or on failure.
  Future<String?> stopRecording() async {
    if (!_isRecording) return null;

    try {
      final path = await FlutterScreenRecording.stopRecordScreen;
      _isRecording = false;
      return path;
    } catch (e) {
      _isRecording = false;
      return null;
    }
  }
}
