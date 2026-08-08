import 'dart:io';

import 'package:equatable/equatable.dart';

import '../../../data/models/class_prediction.dart';

enum DetectionStatus { initial, imageSelected, loading, success, failure }

class DetectionState extends Equatable {
  final DetectionStatus status;
  final File? imageFile;
  final List<ClassPrediction> predictions;
  final String? errorMessage;

  const DetectionState({
    this.status = DetectionStatus.initial,
    this.imageFile,
    this.predictions = const [],
    this.errorMessage,
  });

  /// Top predicted class, or null if there's no result yet.
  String? get topClass =>
      predictions.isNotEmpty ? predictions.first.className : null;

  DetectionState copyWith({
    DetectionStatus? status,
    File? imageFile,
    List<ClassPrediction>? predictions,
    String? errorMessage,
  }) {
    return DetectionState(
      status: status ?? this.status,
      imageFile: imageFile ?? this.imageFile,
      predictions: predictions ?? this.predictions,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, imageFile, predictions, errorMessage];
}
