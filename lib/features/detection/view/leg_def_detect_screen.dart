import 'package:flutter/material.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/constants/routes.dart';
import 'detection_result_config.dart';
import 'detection_screen.dart';

class LegDefDetectScreen extends StatelessWidget {
  const LegDefDetectScreen({super.key});
  static const id = Routes.legDefDetect;

  static const _resultConfigs = {
    'BowLeg': DetectionResultConfig(
      icon: Icons.warning,
      title: 'Result: Bow Leg',
      message:
          'Your scan indicates Bow Leg deformity. We recommend seeing a specialist and following guided exercises. \n \n(Do an MRI so we can check the acl)',
      color: Colors.red,
    ),
    'KnockKnee': DetectionResultConfig(
      icon: Icons.warning,
      title: 'Result: Knock Knee',
      message:
          'Your scan indicates Knock Knee deformity. Please consult a medical expert for advice. \n \n(Do an MRI so we can check the acl)',
      color: Colors.red,
    ),
    'Normal': DetectionResultConfig(
      icon: Icons.check_circle,
      title: 'Result: Normal',
      message: 'No leg deformities detected. Your posture appears normal.',
      color: Colors.green,
    ),
  };

  static const _unknown = DetectionResultConfig(
    icon: Icons.help,
    title: 'Result: Unknown',
    message: 'Prediction result not recognized. Please try again with another image.',
    color: Colors.grey,
  );

  @override
  Widget build(BuildContext context) {
    return DetectionScreen(
      appBarTitle: 'Leg Deformity Detection',
      instructions:
          'Ensure the photo is taken at eye level and captures the full leg with a clear background. Recommended angles include front, side, and rear views.',
      placeholderAsset: 'assets/leg_detect.png',
      uploadButtonLabel: 'Upload Leg Photo',
      detectButtonLabel: 'detect the leg deformity',
      endpoint: ApiConstants.legDeformityEndpoint,
      category: 'Leg Deformity Detection',
      resultConfigs: _resultConfigs,
      unknownResultConfig: _unknown,
    );
  }
}
