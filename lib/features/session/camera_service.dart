import 'package:camera/camera.dart';

class CameraService {
  CameraController? _controller;

  CameraController? get controller => _controller;

  Future<void> init() async {
    final cameras = await availableCameras();
    final frontCamera = cameras.firstWhere(
      (cam) => cam.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );

    _controller = CameraController(
      frontCamera,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await _controller?.initialize();
  }

  Future<void> startStream(
    void Function(CameraImage image) onImage,
  ) async {
    final ctrl = _controller;
    if (ctrl == null || ctrl.value.isStreamingImages) return;
    await ctrl.startImageStream(onImage);
  }

  Future<void> stopStream() async {
    final ctrl = _controller;
    if (ctrl == null || !ctrl.value.isStreamingImages) return;
    await ctrl.stopImageStream();
  }

  void dispose() {
    _controller?.dispose();
    _controller = null;
  }
}

