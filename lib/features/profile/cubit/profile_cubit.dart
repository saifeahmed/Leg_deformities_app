import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/prediction_repository.dart';
import '../../../data/repositories/user_repository.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({
    required AuthRepository authRepository,
    required UserRepository userRepository,
    required PredictionRepository predictionRepository,
  })  : _authRepository = authRepository,
        _userRepository = userRepository,
        _predictionRepository = predictionRepository,
        super(const ProfileState()) {
    load();
  }

  final AuthRepository _authRepository;
  final UserRepository _userRepository;
  final PredictionRepository _predictionRepository;

  Future<void> load() async {
    final user = _authRepository.currentUser;
    if (user == null) {
      emit(state.copyWith(status: ProfileStatus.error));
      return;
    }
    emit(state.copyWith(status: ProfileStatus.loading));
    try {
      final appUser = await _userRepository.fetchUser(user.uid);
      final count = await _predictionRepository.countForUser(user.uid);
      emit(state.copyWith(
        status: ProfileStatus.loaded,
        userName: appUser.name ?? 'No Name',
        userEmail: user.email,
        detectionCount: count,
      ));
    } catch (_) {
      emit(state.copyWith(status: ProfileStatus.error));
    }
  }

  Future<void> logout() async {
    await _authRepository.signOut();
    emit(state.copyWith(status: ProfileStatus.signedOut));
  }

  Future<void> deleteAccount() async {
    final user = _authRepository.currentUser;
    if (user == null) return;

    try {
      await _userRepository.deleteUser(user.uid);
      await _predictionRepository.deleteAllForUser(user.uid);
      await _authRepository.deleteCurrentUser();
      emit(state.copyWith(status: ProfileStatus.signedOut));
    } catch (_) {
      emit(state.copyWith(
        status: ProfileStatus.deleteFailed,
        errorMessage: 'Failed to delete account. Try re-authenticating.',
      ));
    }
  }
}
