import 'package:equatable/equatable.dart';

import '../../../data/models/scan_record.dart';

enum HistoryStatus { loading, loaded, error, unauthenticated }

class HistoryState extends Equatable {
  final HistoryStatus status;
  final List<ScanRecord> scans;

  const HistoryState({
    this.status = HistoryStatus.loading,
    this.scans = const [],
  });

  HistoryState copyWith({HistoryStatus? status, List<ScanRecord>? scans}) {
    return HistoryState(
      status: status ?? this.status,
      scans: scans ?? this.scans,
    );
  }

  @override
  List<Object?> get props => [status, scans];
}
