import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/prediction_repository.dart';
import '../../../data/repositories/user_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required AuthRepository authRepository,
    required UserRepository userRepository,
    required PredictionRepository predictionRepository,
  })  : _authRepository = authRepository,
        _userRepository = userRepository,
        _predictionRepository = predictionRepository,
        super(const HomeState()) {
    load();
  }

  final AuthRepository _authRepository;
  final UserRepository _userRepository;
  final PredictionRepository _predictionRepository;

  Future<void> load() async {
    emit(state.copyWith(status: HomeStatus.loading));
    final user = _authRepository.currentUser;
    if (user == null) {
      emit(state.copyWith(status: HomeStatus.error));
      return;
    }
    try {
      final appUser = await _userRepository.fetchUser(user.uid);
      final recent = await _predictionRepository.fetchRecent(user.uid, limit: 2);
      emit(state.copyWith(
        status: HomeStatus.loaded,
        userName: appUser.name,
        recentScans: recent,
      ));
    } catch (_) {
      emit(state.copyWith(status: HomeStatus.error));
    }
  }
}
