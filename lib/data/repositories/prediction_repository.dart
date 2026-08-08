import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;

import '../models/class_prediction.dart';
import '../models/scan_record.dart';

/// Thrown when the detection API call fails or returns nothing usable.
class PredictionException implements Exception {
  final String message;
  const PredictionException(this.message);
  @override
  String toString() => message;
}

/// Wraps both calls to the external ML detection API and reads/writes
/// of the `predictions` Firestore collection. This is what used to be
/// duplicated across `acl_detect.dart` and `leg_def_detect.dart`.
class PredictionRepository {
  PredictionRepository({FirebaseFirestore? firestore, http.Client? client})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        _client = client ?? http.Client();

  final FirebaseFirestore _firestore;
  final http.Client _client;

  CollectionReference<Map<String, dynamic>> get _predictions =>
      _firestore.collection('predictions');

  /// Uploads [imageFile] to [endpoint] and returns the parsed class
  /// predictions. Throws [PredictionException] on any failure.
  Future<List<ClassPrediction>> classifyImage({
    required Uri endpoint,
    required File imageFile,
  }) async {
    final request = http.MultipartRequest('POST', endpoint)
      ..files.add(await http.MultipartFile.fromPath('image', imageFile.path));

    final streamedResponse = await _client.send(request);

    if (streamedResponse.statusCode != 200) {
      throw PredictionException(
        'Failed with status: ${streamedResponse.statusCode}',
      );
    }

    final body = await streamedResponse.stream.bytesToString();
    final decoded = jsonDecode(body) as Map<String, dynamic>;
    final rawPredictions = decoded['predictions'] as List<dynamic>?;

    if (rawPredictions == null || rawPredictions.isEmpty) {
      throw const PredictionException('No prediction returned.');
    }

    return rawPredictions
        .map((p) => ClassPrediction.fromJson(p as Map<String, dynamic>))
        .toList();
  }

  Future<void> savePrediction({
    required String userId,
    required String category,
    required List<ClassPrediction> predictions,
  }) {
    return _predictions.add({
      'userId': userId,
      'timestamp': FieldValue.serverTimestamp(),
      'category': category,
      'predictions': predictions.map((p) => p.toJson()).toList(),
    });
  }

  Future<List<ScanRecord>> fetchRecent(String userId, {int limit = 2}) async {
    final snapshot = await _predictions
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .get();
    return snapshot.docs.map(ScanRecord.fromDoc).toList();
  }

  Future<int> countForUser(String userId) async {
    final snapshot = await _predictions.where('userId', isEqualTo: userId).get();
    return snapshot.docs.length;
  }

  Stream<List<ScanRecord>> watchAll(String userId) {
    return _predictions
        .where('userId', isEqualTo: userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(ScanRecord.fromDoc).toList());
  }

  Future<void> deleteAllForUser(String userId) async {
    final snapshot = await _predictions.where('userId', isEqualTo: userId).get();
    for (final doc in snapshot.docs) {
      await doc.reference.delete();
    }
  }
}
