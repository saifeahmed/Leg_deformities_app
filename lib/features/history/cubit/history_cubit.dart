import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/scan_record.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/prediction_repository.dart';
import 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit({
    required AuthRepository authRepository,
    required PredictionRepository predictionRepository,
  })  : _predictionRepository = predictionRepository,
        super(const HistoryState()) {
    final user = authRepository.currentUser;
    if (user == null) {
      emit(state.copyWith(status: HistoryStatus.unauthenticated));
      return;
    }
    _subscription = _predictionRepository.watchAll(user.uid).listen(
      (scans) => emit(state.copyWith(status: HistoryStatus.loaded, scans: scans)),
      onError: (_) => emit(state.copyWith(status: HistoryStatus.error)),
    );
  }

  final PredictionRepository _predictionRepository;
  StreamSubscription<List<ScanRecord>>? _subscription;

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
