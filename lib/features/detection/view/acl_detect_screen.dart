import 'package:flutter/material.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/constants/routes.dart';
import 'detection_result_config.dart';
import 'detection_screen.dart';

class AclDetectScreen extends StatelessWidget {
  const AclDetectScreen({super.key});
  static const id = Routes.aclDetect;

  static const _resultConfigs = {
    'healthy': DetectionResultConfig(
      icon: Icons.check_circle,
      title: 'Result: Healthy',
      message:
          'The ligament appears healthy. No signs of injury detected.',
      color: Colors.green,
    ),
    'partially_injured': DetectionResultConfig(
      icon: Icons.warning_amber_rounded,
      title: 'Result: Partially Injured',
      message:
          'Partial injury detected in the ligament. Consider further medical examination.',
      color: Colors.orange,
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
      appBarTitle: 'Acl detection',
      instructions:
          'Upload a clear MRI image showing the knee from the side (sagittal view). Make sure the image is not blurry and in JPG or PNG format. Tap Upload Photo to start the ACL detection process. Wait a few seconds to get the result: healthy, or partially injured.',
      placeholderAsset: 'assets/leg_detect.png',
      uploadButtonLabel: 'Upload MRI Photo',
      detectButtonLabel: 'detect the ACL',
      endpoint: ApiConstants.aclEndpoint,
      category: 'ACL Detection',
      resultConfigs: _resultConfigs,
      unknownResultConfig: _unknown,
    );
  }
}
