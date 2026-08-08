import 'package:equatable/equatable.dart';

import '../../../data/models/scan_record.dart';

enum HomeStatus { initial, loading, loaded, error }

class HomeState extends Equatable {
  final HomeStatus status;
  final String? userName;
  final List<ScanRecord> recentScans;

  const HomeState({
    this.status = HomeStatus.initial,
    this.userName,
    this.recentScans = const [],
  });

  HomeState copyWith({
    HomeStatus? status,
    String? userName,
    List<ScanRecord>? recentScans,
  }) {
    return HomeState(
      status: status ?? this.status,
      userName: userName ?? this.userName,
      recentScans: recentScans ?? this.recentScans,
    );
  }

  @override
  List<Object?> get props => [status, userName, recentScans];
}
