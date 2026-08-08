import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/routes.dart';
import '../../../core/utils/prediction_display.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/prediction_repository.dart';
import '../../../widgets/history_view.dart';
import '../../../widgets/main_bottom_nav.dart';
import '../cubit/history_cubit.dart';
import '../cubit/history_state.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});
  static const id = Routes.history;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HistoryCubit(
        authRepository: context.read<AuthRepository>(),
        predictionRepository: context.read<PredictionRepository>(),
      ),
      child: const _HistoryView(),
    );
  }
}

class _HistoryView extends StatelessWidget {
  const _HistoryView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HistoryCubit, HistoryState>(
      builder: (context, state) {
        Widget body;
        switch (state.status) {
          case HistoryStatus.unauthenticated:
            body = const Center(child: Text('User not logged in'));
            break;
          case HistoryStatus.loading:
            body = const Center(child: CircularProgressIndicator());
            break;
          case HistoryStatus.error:
            body = const Center(child: Text('Error loading history'));
            break;
          case HistoryStatus.loaded:
            if (state.scans.isEmpty) {
              body = const Center(child: Text('No predictions yet.'));
            } else {
              body = ListView.builder(
                itemCount: state.scans.length,
                itemBuilder: (context, index) {
                  final scan = state.scans[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: histoy_view(
                      category: scan.category,
                      prediction: PredictionDisplay.label(scan.topClass),
                      time: scan.timestamp != null
                          ? DateFormat('dd MMM yyyy – hh:mm a')
                              .format(scan.timestamp!)
                          : 'Unknown',
                      color: PredictionDisplay.dotColor(scan.topClass),
                      icon: PredictionDisplay.icon(scan.topClass),
                    ),
                  );
                },
              );
            }
            break;
        }

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: const Text('History'),
            backgroundColor: Colors.white,
          ),
          body: Padding(padding: const EdgeInsets.all(15), child: body),
          bottomNavigationBar: const MainBottomNav(currentIndex: 1),
        );
      },
    );
  }
}
