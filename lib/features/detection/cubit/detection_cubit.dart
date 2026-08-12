import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/prediction_repository.dart';
import 'detection_state.dart';

class DetectionCubit extends Cubit<DetectionState> {
  DetectionCubit({
    required PredictionRepository predictionRepository,
    required AuthRepository authRepository,
    required this.endpoint,
    required this.category,
  })  : _predictionRepository = predictionRepository,
        _authRepository = authRepository,
        super(const DetectionState());

  final PredictionRepository _predictionRepository;
  final AuthRepository _authRepository;
  final Uri endpoint;
  final String category;

  final _picker = ImagePicker();

  Future<void> pickImage(ImageSource source) async {
    final picked = await _picker.pickImage(source: source);
    if (picked != null) {
      emit(state.copyWith(
        status: DetectionStatus.imageSelected,
        imageFile: File(picked.path),
      ));
    }
  }

  Future<void> classify() async {
    final image = state.imageFile;
    if (image == null) {
      emit(state.copyWith(
        status: DetectionStatus.failure,
        errorMessage: 'Please pick an image first.',
      ));
      return;
    }

    final user = _authRepository.currentUser;
    if (user == null) {
      emit(state.copyWith(
        status: DetectionStatus.failure,
        errorMessage: 'You must be logged in to run a detection.',
      ));
      return;
    }

    emit(state.copyWith(status: DetectionStatus.loading));

    try {
      final predictions = await _predictionRepository.classifyImage(
        endpoint: endpoint,
        imageFile: image,
      );

      await _predictionRepository.savePrediction(
        userId: user.uid,
        category: category,
        predictions: predictions,
      );

      emit(state.copyWith(
        status: DetectionStatus.success,
        predictions: predictions,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: DetectionStatus.failure,
        errorMessage: e.toString(),
      ));
    }
  }
}
