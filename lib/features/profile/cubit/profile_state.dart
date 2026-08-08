import 'package:equatable/equatable.dart';

enum ProfileStatus { loading, loaded, error, signedOut, deleteFailed }

class ProfileState extends Equatable {
  final ProfileStatus status;
  final String? userName;
  final String? userEmail;
  final int detectionCount;
  final String? errorMessage;

  const ProfileState({
    this.status = ProfileStatus.loading,
    this.userName,
    this.userEmail,
    this.detectionCount = 0,
    this.errorMessage,
  });

  ProfileState copyWith({
    ProfileStatus? status,
    String? userName,
    String? userEmail,
    int? detectionCount,
    String? errorMessage,
  }) {
    return ProfileState(
      status: status ?? this.status,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      detectionCount: detectionCount ?? this.detectionCount,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props =>
      [status, userName, userEmail, detectionCount, errorMessage];
}
