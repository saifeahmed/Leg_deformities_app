import 'package:flutter/material.dart';

/// How a given predicted class should be presented in the result
/// dialog after a detection completes. Each detection screen supplies
/// its own map of className -> config.
class DetectionResultConfig {
  final IconData icon;
  final String title;
  final String message;
  final Color color;

  const DetectionResultConfig({
    required this.icon,
    required this.title,
    required this.message,
    required this.color,
  });
}
