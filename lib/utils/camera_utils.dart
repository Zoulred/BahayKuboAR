import 'package:camera/camera.dart';

class CameraUtils {
  static Future<CameraDescription> getCamera() async {
    final cameras = await availableCameras();

    // Prefer back camera
    final backCamera = cameras.firstWhere(
      (camera) => camera.lensDirection == CameraLensDirection.back,
      orElse: () => cameras.first,
    );

    return backCamera;
  }

  static Future<bool> checkCameraPermission() async {
    // For now, return true - in real app, use permission_handler
    return true;
  }
}
