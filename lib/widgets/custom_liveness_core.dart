import 'dart:io';
import 'dart:math';
import 'package:facial_liveness_verification/facial_liveness_verification.dart';
import 'package:facial_liveness_verification/src/core/dependencies.dart';
import 'package:facial_liveness_verification/src/core/interfaces.dart';

class CustomCameraManager implements ICameraManager {
  CameraController? _controller;
  final LivenessConfig _config;

  CustomCameraManager(this._config);

  @override
  CameraController? get controller => _controller;

  @override
  bool get isInitialized =>
      _controller != null && _controller!.value.isInitialized;

  @override
  Future<void> initialize() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      throw Exception('No cameras available');
    }

    final frontCamera = cameras.firstWhere(
      (camera) => camera.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );

    _controller = CameraController(
      frontCamera,
      _config.cameraResolution,
      enableAudio: false,
      imageFormatGroup: Platform.isIOS ? ImageFormatGroup.bgra8888 : ImageFormatGroup.yuv420,
    );

    await _controller!.initialize();
  }

  @override
  Future<void> testMLKitSetup() async {
    final testDetector = FaceDetector(
      options: FaceDetectorOptions(
        performanceMode: FaceDetectorMode.fast,
        enableLandmarks: false,
        enableClassification: false,
        minFaceSize: 0.1,
      ),
    );
    await testDetector.close();
  }

  @override
  Future<void> startImageStream(Function(CameraImage) onImage) async {
    if (_controller == null || !_controller!.value.isInitialized) return;
    await _controller!.startImageStream(onImage);
  }

  @override
  Future<void> stopImageStream() async {
    if (_controller != null && _controller!.value.isStreamingImages) {
      await _controller!.stopImageStream();
    }
  }

  @override
  Future<void> dispose() async {
    await stopImageStream();
    await _controller?.dispose();
    _controller = null;
  }
}

class CustomImageConverter implements IImageConverter {
  final CustomCameraManager cameraManager;
  
  const CustomImageConverter(this.cameraManager);

  @override
  Future<InputImage?> createInputImage(CameraImage image) async {
    try {
      Uint8List bytes;
      int bytesPerRow;
      InputImageFormat format;

      if (image.format.group == ImageFormatGroup.bgra8888) {
        bytes = image.planes[0].bytes;
        bytesPerRow = image.planes[0].bytesPerRow;
        format = InputImageFormat.bgra8888;
      } else if (image.format.group == ImageFormatGroup.yuv420) {
        bytes = _createNV21Bytes(image);
        bytesPerRow = image.width;
        format = InputImageFormat.nv21;
      } else {
        return null;
      }

      int sensorOrientation = 270;
      if (cameraManager.controller != null) {
        sensorOrientation = cameraManager.controller!.description.sensorOrientation;
      }
      
      InputImageRotation rotation;
      switch (sensorOrientation) {
        case 90:
          rotation = InputImageRotation.rotation90deg;
          break;
        case 180:
          rotation = InputImageRotation.rotation180deg;
          break;
        case 0:
          rotation = InputImageRotation.rotation0deg;
          break;
        case 270:
        default:
          rotation = InputImageRotation.rotation270deg;
          break;
      }

      return InputImage.fromBytes(
        bytes: bytes,
        metadata: InputImageMetadata(
          size: Size(image.width.toDouble(), image.height.toDouble()),
          rotation: rotation,
          format: format,
          bytesPerRow: bytesPerRow,
        ),
      );
    } catch (e) {
      return null;
    }
  }

  Uint8List _createNV21Bytes(CameraImage image) {
    final yPlane = image.planes[0];
    final uPlane = image.planes[1];
    final vPlane = image.planes[2];

    final ySize = image.width * image.height;
    final uvSize = (image.width * image.height) ~/ 4;
    final nv21Bytes = Uint8List(ySize + 2 * uvSize);

    _copyPlaneWithStride(yPlane, nv21Bytes, 0, image.width, image.height);

    int uvIndex = ySize;
    for (int i = 0; i < uvSize; i++) {
      final uvPixelIndex = i ~/ image.width * (uPlane.bytesPerRow ~/ 2) + i % image.width;
      if (uvPixelIndex < vPlane.bytes.length && uvPixelIndex < uPlane.bytes.length) {
        nv21Bytes[uvIndex++] = vPlane.bytes[uvPixelIndex];
        nv21Bytes[uvIndex++] = uPlane.bytes[uvPixelIndex];
      } else {
        final minLength = min(vPlane.bytes.length, uPlane.bytes.length);
        final safeIndex = i % minLength.toInt();
        nv21Bytes[uvIndex++] = vPlane.bytes[safeIndex];
        nv21Bytes[uvIndex++] = uPlane.bytes[safeIndex];
      }
    }
    return nv21Bytes;
  }

  void _copyPlaneWithStride(Plane plane, Uint8List destination, int destOffset, int width, int height) {
    final srcBytes = plane.bytes;
    final srcStride = plane.bytesPerRow;

    for (int y = 0; y < height; y++) {
      final srcOffset = y * srcStride;
      final destStart = destOffset + y * width;
      final copyLength = min(width, srcBytes.length - srcOffset);

      if (copyLength > 0) {
        destination.setRange(destStart, destStart + copyLength, srcBytes, srcOffset);
      }
    }
  }
}
