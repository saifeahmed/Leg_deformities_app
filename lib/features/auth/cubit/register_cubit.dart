import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/user_repository.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit({
    required AuthRepository authRepository,
    required UserRepository userRepository,
  })  : _authRepository = authRepository,
        _userRepository = userRepository,
        super(const RegisterState());

  final AuthRepository _authRepository;
  final UserRepository _userRepository;

  Future<void> register({
    required String email,
    required String password,
    required String name,
  }) async {
    emit(state.copyWith(status: RegisterStatus.loading));
    try {
      final credential =
          await _authRepository.register(email: email, password: password);

      // NOTE: the original register_screen.dart also wrote the raw
      // password into the Firestore `users` document. That's a
      // security issue (plaintext password at rest) independent of
      // the MVVM refactor, so it's intentionally dropped here —
      // Firebase Auth already owns the password.
      await _userRepository.saveUserData(
        uid: credential.user!.uid,
        data: {'email': email, 'name': name},
      );

      emit(state.copyWith(status: RegisterStatus.success));
    } on FirebaseAuthException catch (e) {
      final message = switch (e.code) {
        'weak-password' => 'Weak password.',
        'email-already-in-use' => 'The account already exists for that email.',
        _ => 'There was an error.',
      };
      emit(state.copyWith(
        status: RegisterStatus.failure,
        errorMessage: message,
      ));
    } catch (_) {
      emit(state.copyWith(
        status: RegisterStatus.failure,
        errorMessage: 'There was an error.',
      ));
    }
  }
}
