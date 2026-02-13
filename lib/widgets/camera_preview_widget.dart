import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraPreviewWidget extends StatefulWidget {
  const CameraPreviewWidget({super.key});

  @override
  State<CameraPreviewWidget> createState() => _CameraPreviewWidgetState();
}

class _CameraPreviewWidgetState extends State<CameraPreviewWidget> {
  CameraController? _controller;
  bool _isInitialized = false;

  // Position offsets for dragging — starts top-right
  double _xPos = -1; // sentinel; set in didChangeDependencies
  double _yPos = 48;

  static const double _previewWidth = 120;
  static const double _previewHeight = 160;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;

      // Prefer front camera
      final frontCamera = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );

      _controller = CameraController(
        frontCamera,
        ResolutionPreset.low,
        enableAudio: false,
      );

      await _controller!.initialize();
      if (mounted) {
        setState(() => _isInitialized = true);
      }
    } catch (_) {
      // Camera init failed — widget will show placeholder
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Default to top-right with 16px padding
    if (_xPos < 0) {
      _xPos = MediaQuery.of(context).size.width - _previewWidth - 16;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: _xPos,
      top: _yPos,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _xPos += details.delta.dx;
            _yPos += details.delta.dy;

            // Clamp within screen bounds
            final size = MediaQuery.of(context).size;
            _xPos = _xPos.clamp(0, size.width - _previewWidth);
            _yPos = _yPos.clamp(0, size.height - _previewHeight);
          });
        },
        child: Container(
          width: _previewWidth,
          height: _previewHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.6),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 12,
                spreadRadius: 2,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: _isInitialized && _controller != null
                ? CameraPreview(_controller!)
                : Container(
                    color: Colors.black87,
                    child: const Center(
                      child: Icon(
                        Icons.videocam_off,
                        color: Colors.white54,
                        size: 32,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
