import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'overview_screen.dart';
import 'package:facial_liveness_verification/facial_liveness_verification.dart';
import '../widgets/custom_liveness_core.dart';

class LivenessScreen extends StatefulWidget {
  const LivenessScreen({super.key});

  @override
  State<LivenessScreen> createState() => _LivenessScreenState();
}

class _LivenessScreenState extends State<LivenessScreen> {
  LivenessDetector? _detector;
  String status = "Verifying identity...";

  static const Color kBlue = Color(0xFF1A73E8);
  static const Color kBg = Color(0xFFF8F9FA);

  @override
  void initState() {
    super.initState();
    _startLiveness();
  }

  Future<void> _startLiveness() async {
    final config = const LivenessConfig(
      challenges: [
        ChallengeType.smile,
        ChallengeType.blink,
        ChallengeType.turnLeft,
      ],
      enableAntiSpoofing: true,
      challengeTimeout: Duration(seconds: 10),
    );

    final customManager = CustomCameraManager(config);
    final customConverter = CustomImageConverter(customManager);

    final detector = LivenessDetector(
      config,
      cameraManager: customManager,
      imageConverter: customConverter,
    );

    try {
      await detector.initialize();

      setState(() {
        _detector = detector;
      });

      await detector.start();

      detector.stateStream.listen((state) {
      if (!mounted) return;

      if (state.type == LivenessStateType.completed) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const OverviewScreen(),
          ),
        );
      }

      setState(() {
        if (state.type == LivenessStateType.noFace) {
          status = state.message ?? "No face detected";
        } else if (state.type == LivenessStateType.error) {
          status = state.error?.message ?? "Detection error";
        } else if (state.type == LivenessStateType.positioning) {
          status = state.message ?? "Please center your face";
        } else if (state.type == LivenessStateType.challengeInProgress) {
          status = state.currentChallenge?.name ?? "Do challenge";
        } else {
          status = "Detecting... please hold still";
        }
      });
    });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        status = "Error: $e";
      });
    }
  }

  @override
  void dispose() {
    _detector?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final camera = _detector?.cameraController;

    return Scaffold(
      backgroundColor: kBg,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: kBlue, width: 3),
              ),
              child: ClipOval(
                child: camera != null && camera.value.isInitialized
                    ? CameraPreview(camera)
                    : const Center(child: CircularProgressIndicator()),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              status,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: kBlue,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
