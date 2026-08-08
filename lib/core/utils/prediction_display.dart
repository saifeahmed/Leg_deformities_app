import 'package:flutter/material.dart';

/// Formatting helpers for a raw ML class label (e.g. "BowLeg",
/// "healthy"). Previously copy-pasted in both `home_page.dart` and
/// `histroy_screen.dart` — now lives in one place.
class PredictionDisplay {
  const PredictionDisplay._();

  static String label(String className) {
    switch (className) {
      case 'BowLeg':
        return 'Abnormal - Bow Leg detected';
      case 'KnockKnee':
        return 'Abnormal - KnockKnee detected';
      case 'Normal':
        return 'Normal - No deformities detected';
      case 'healthy':
        return 'Healthy - No ACL issues detected';
      case 'partially_injured':
        return 'Warning - Partially injured ACL';
      default:
        return className;
    }
  }

  static Color dotColor(String className) {
    switch (className) {
      case 'Normal':
      case 'healthy':
        return Colors.green;
      case 'partially_injured':
        return Colors.orange;
      case 'BowLeg':
      case 'KnockKnee':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  static IconData icon(String className) {
    switch (className) {
      case 'Normal':
      case 'healthy':
        return Icons.check_circle;
      case 'partially_injured':
        return Icons.warning_amber_rounded;
      case 'BowLeg':
      case 'KnockKnee':
        return Icons.error;
      default:
        return Icons.help_outline;
    }
  }

  static String timeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inDays >= 1) {
      return '${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago';
    } else if (diff.inHours >= 1) {
      return '${diff.inHours} hour${diff.inHours > 1 ? 's' : ''} ago';
    } else {
      return '${diff.inMinutes} min ago';
    }
  }
}
