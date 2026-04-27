import 'dart:math';

import 'package:flutter/material.dart';

class FaceAnalyzer {
  int liveCount = 0;
  int notLiveCount = 0;

  Rect? previousBox;

  String analyze(Rect? currentBox) {
    if (currentBox == null) {
      return "No face detected";
    }

    if (previousBox != null) {
      final moved = detectMovement(previousBox!, currentBox);

      if (moved) {
        liveCount++;
      } else {
        notLiveCount++;
      }

      if (liveCount > 15) return "Live";
      if (notLiveCount > 10) return "Not Live";
    }

    previousBox = currentBox;
    return "Analyzing...";
  }

  bool detectMovement(Rect prev, Rect curr) {
    final dx = (prev.center.dx - curr.center.dx).abs();
    final dy = (prev.center.dy - curr.center.dy).abs();

    final distance = sqrt(dx * dx + dy * dy);

    return distance > 5;
  }
}
