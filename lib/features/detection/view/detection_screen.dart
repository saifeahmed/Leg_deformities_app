import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/prediction_repository.dart';
import '../cubit/detection_cubit.dart';
import '../cubit/detection_state.dart';
import 'detection_result_config.dart';

/// Shared UI for "pick a photo -> run detection -> show a result
/// dialog" screens. Previously `acl_detect.dart` and
/// `leg_def_detect.dart` were near-identical copies of this same
/// screen; now there's one implementation, and each detection type
/// supplies only what actually differs: copy, the backend endpoint,
/// the Firestore category label, and how each predicted class should
/// be presented.
class DetectionScreen extends StatelessWidget {
  const DetectionScreen({
    super.key,
    required this.appBarTitle,
    required this.instructions,
    required this.placeholderAsset,
    required this.uploadButtonLabel,
    required this.detectButtonLabel,
    required this.endpoint,
    required this.category,
    required this.resultConfigs,
    required this.unknownResultConfig,
  });

  final String appBarTitle;
  final String instructions;
  final String placeholderAsset;
  final String uploadButtonLabel;
  final String detectButtonLabel;
  final Uri endpoint;
  final String category;

  /// className -> how to present it in the result dialog.
  final Map<String, DetectionResultConfig> resultConfigs;

  /// Shown when the backend returns a class this screen doesn't
  /// recognize.
  final DetectionResultConfig unknownResultConfig;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DetectionCubit(
        predictionRepository: context.read<PredictionRepository>(),
        authRepository: context.read<AuthRepository>(),
        endpoint: endpoint,
        category: category,
      ),
      child: _DetectionView(
        appBarTitle: appBarTitle,
        instructions: instructions,
        placeholderAsset: placeholderAsset,
        uploadButtonLabel: uploadButtonLabel,
        detectButtonLabel: detectButtonLabel,
        resultConfigs: resultConfigs,
        unknownResultConfig: unknownResultConfig,
      ),
    );
  }
}

class _DetectionView extends StatelessWidget {
  const _DetectionView({
    required this.appBarTitle,
    required this.instructions,
    required this.placeholderAsset,
    required this.uploadButtonLabel,
    required this.detectButtonLabel,
    required this.resultConfigs,
    required this.unknownResultConfig,
  });

  final String appBarTitle;
  final String instructions;
  final String placeholderAsset;
  final String uploadButtonLabel;
  final String detectButtonLabel;
  final Map<String, DetectionResultConfig> resultConfigs;
  final DetectionResultConfig unknownResultConfig;

  void _showError(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showResultDialog(BuildContext context, DetectionResultConfig config) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        icon: Icon(config.icon, color: config.color),
        title: Text(config.title, style: TextStyle(color: config.color)),
        content: Text(config.message),
        actions: [
          TextButton(
            child: const Text('OK'),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DetectionCubit, DetectionState>(
      listener: (context, state) {
        if (state.status == DetectionStatus.failure) {
          _showError(context, state.errorMessage ?? 'Something went wrong.');
        } else if (state.status == DetectionStatus.success) {
          final config = resultConfigs[state.topClass] ?? unknownResultConfig;
          _showResultDialog(context, config);
        }
      },
      child: BlocBuilder<DetectionCubit, DetectionState>(
        builder: (context, state) {
          final isLoading = state.status == DetectionStatus.loading;
          return ModalProgressHUD(
            inAsyncCall: isLoading,
            child: Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                title: Text(appBarTitle),
                backgroundColor: Colors.white,
                centerTitle: true,
              ),
              body: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text(
                      'Instructions',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text(
                      instructions,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Container(
                      width: double.infinity,
                      height: 500,
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12.withOpacity(0.15),
                            blurRadius: 6,
                            offset: const Offset(0, 4),
                          ),
                        ],
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        image: DecorationImage(
                          image: AssetImage(placeholderAsset),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (state.imageFile == null && !isLoading)
                                    Image.asset('assets/uploadgpt.png',
                                        fit: BoxFit.contain),
                                  if (isLoading)
                                    Image.asset('assets/wating.png',
                                        fit: BoxFit.cover),
                                  if (state.imageFile != null && !isLoading)
                                    Image.file(
                                      state.imageFile!,
                                      fit: BoxFit.cover,
                                      height: 400,
                                      width: 300,
                                    ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: ElevatedButton.icon(
                              onPressed: () => context
                                  .read<DetectionCubit>()
                                  .pickImage(ImageSource.gallery),
                              icon: const Icon(Icons.upload_file),
                              label: Text(uploadButtonLabel),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 20, horizontal: 24),
                                textStyle: const TextStyle(fontSize: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 50),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        fixedSize: const Size(10, 60),
                        backgroundColor: const Color.fromARGB(255, 5, 116, 160),
                        foregroundColor:
                            const Color.fromARGB(255, 255, 255, 255),
                        padding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 24),
                        textStyle: const TextStyle(fontSize: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () => context.read<DetectionCubit>().classify(),
                      child: Text(detectButtonLabel),
                    ),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
