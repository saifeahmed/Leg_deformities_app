import 'package:flutter/material.dart';

/// Replaces the original `helper/showmessage.dart` (its contents
/// weren't in the uploaded project, but `login_screen.dart` imported
/// it, so it's reconstructed here from how it was called).
void showmessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}
