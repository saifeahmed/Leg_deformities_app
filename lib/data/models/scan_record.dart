import 'package:cloud_firestore/cloud_firestore.dart';

import 'class_prediction.dart';

class ScanRecord {
  final String id;
  final String userId;
  final String category;
  final List<ClassPrediction> predictions;
  final DateTime? timestamp;

  const ScanRecord({
    required this.id,
    required this.userId,
    required this.category,
    required this.predictions,
    required this.timestamp,
  });

  String get topClass =>
      predictions.isNotEmpty ? predictions.first.className : 'Unknown';

  factory ScanRecord.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    final rawPredictions = (data['predictions'] as List<dynamic>? ?? []);
    return ScanRecord(
      id: doc.id,
      userId: data['userId'] as String? ?? '',
      category: data['category'] as String? ?? 'Scan Result',
      predictions: rawPredictions
          .map((p) => ClassPrediction.fromJson(p as Map<String, dynamic>))
          .toList(),
      timestamp: (data['timestamp'] as Timestamp?)?.toDate(),
    );
  }
}
